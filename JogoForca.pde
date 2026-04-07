String[][] temaFilmes = {
  {"AVATAR", "Alienígenas azuis gigantes"},
  {"TITANIC", "O navio que não afundava (mas afundou)"},
  {"MATRIX", "Pílula vermelha ou pílula azul?"},
  {"SHREK", "O ogro mais famoso do cinema"},
  {"GLADIADOR", "Maximus busca vingança em Roma"}
};

String[][] temaJogos = {
  {"MINECRAFT", "Tudo é feito de blocos"},
  {"MARIO", "O encanador de bigode"},
  {"TETRIS", "Encaixando peças que caem"},
  {"ZELDA", "O herói se chama Link"},
  {"POKEMON", "Temos que pegar todos"}
};

String[][] temaPaises = {
  {"BRASIL", "Terra do Carnaval e do Futebol"},
  {"JAPAO", "A terra do sol nascente"},
  {"FRANCA", "Onde fica a Torre Eiffel"},
  {"ITALIA", "Famosa pela Pizza e Coliseu"},
  {"MEXICO", "Terra dos Sombreros e Tacos"}
};

String palavraSecreta = "";
String dicaAtual = "";
String temaAtual = ""; 
String letrasAdivinhadas = ""; 
int erros = 0;
int maxErros = 6; 

int estadoJogo = 0;
int pontuacaoTotal = 0;
boolean vitoria = false;
boolean dicaComprada = false;

String mensagemFeedback = "";
int tempoMensagem = 0;

PFont fonteTitulo, fonteBotoes, fontePalavra, fonteUI, fonteDica;

color corFundo = #2B2B2B;
color corTextoPrincipal = #F0F0F0;
color corDestaque1 = #FFCC00;
color corAcerto = #00FF88;
color corErro = #FF4444;
color corForca = #888888;

void setup() {
  size(850, 650);
  
  fonteTitulo = createFont("Arial Bold", 70, true);
  fonteBotoes = createFont("Arial Bold", 28, true);
  fontePalavra = createFont("Courier New Bold", 60, true);
  fonteUI = createFont("Arial", 22, true);
  fonteDica = createFont("Arial Italic", 20, true);
  
  smooth(); 
}

void iniciarPartida(int opcaoEscolhida) {
  String[][] matrizEscolhida;
  
  if (opcaoEscolhida == 1) { matrizEscolhida = temaFilmes; temaAtual = "FILMES CLÁSSICOS"; }
  else if (opcaoEscolhida == 2) { matrizEscolhida = temaJogos; temaAtual = "JOGOS FAMOSOS"; }
  else { matrizEscolhida = temaPaises; temaAtual = "PAÍSES DO MUNDO"; }
  
  int linhaSorteada = int(random(matrizEscolhida.length));
  
  palavraSecreta = matrizEscolhida[linhaSorteada][0]; 
  dicaAtual = matrizEscolhida[linhaSorteada][1];      
  
  letrasAdivinhadas = "";
  erros = 0;
  vitoria = false;
  dicaComprada = false; 
  mensagemFeedback = "";
  estadoJogo = 1; 
}

void draw() {
  background(corFundo); 
  
  if (estadoJogo == 0) {
    desenharTelaMenu();
  } else if (estadoJogo == 1 || estadoJogo == 2) {
    desenharTelaJogoPrincipal();
    if (estadoJogo == 2) desenharSobreposicaoFimDeJogo();
  }
}

void desenharTelaMenu() {
  textAlign(CENTER, CENTER);
  textFont(fonteTitulo);
  
  fill(0, 150); text("JOGO DA FORCA", width/2 + 5, 125 + 5); 
  fill(corDestaque1); text("JOGO DA FORCA", width/2, 125);
  
  textFont(fonteUI);
  fill(corTextoPrincipal, 180);
  text("Escolha um tema com o Mouse ou Teclado:", width/2, 220);
  
  desenharBotaoMenu(width/2, 310, "1", "FILMES", #00BFFF);
  desenharBotaoMenu(width/2, 400, "2", "JOGOS", corAcerto);
  desenharBotaoMenu(width/2, 490, "3", "PAÍSES", #FF69B4);
  
  fill(corTextoPrincipal);
  text("Pontuação Atual: " + pontuacaoTotal, width/2, 590);
}

void desenharBotaoMenu(float x, float y, String num, String txt, color cor) {
  rectMode(CENTER);
  if (mouseSobre(x, y, 350, 70)) {
    fill(cor, 40); 
    strokeWeight(5);
  } else {
    noFill();
    strokeWeight(3);
  }
  stroke(cor);
  rect(x, y, 350, 70, 15);
  
  textAlign(LEFT, CENTER);
  textFont(fonteBotoes);
  fill(cor); text("[ " + num + " ]", x - 145, y - 2);
  fill(corTextoPrincipal); text(txt, x - 65, y - 2);
}

void desenharTelaJogoPrincipal() {
  noStroke(); fill(0, 80); rect(0, 0, width, 60);
  textFont(fonteUI); textAlign(LEFT, CENTER);
  fill(corDestaque1); text("TEMA: " + temaAtual, 30, 30);
  
  textAlign(RIGHT, CENTER);
  if (pontuacaoTotal < 0) fill(corErro); else fill(corAcerto);
  text("PONTOS: " + pontuacaoTotal, width - 30, 30);
  
  stroke(corForca); strokeWeight(12); strokeCap(ROUND);
  line(180, 500, 380, 500); line(280, 500, 280, 150); line(280, 150, 450, 150);
  stroke(#A52A2A); strokeWeight(6); line(450, 150, 450, 200);
  
  stroke(corTextoPrincipal); strokeWeight(6); noFill();
  if (erros >= 1) ellipse(450, 230, 60, 60);
  if (erros >= 2) line(450, 260, 450, 370);
  if (erros >= 3) line(450, 280, 390, 340);
  if (erros >= 4) line(450, 280, 510, 340);
  if (erros >= 5) line(450, 370, 400, 450);
  if (erros >= 6) { 
    line(450, 370, 500, 450); 
    stroke(corErro); strokeWeight(3);
    line(435, 220, 445, 230); line(445, 220, 435, 230); 
    line(455, 220, 465, 230); line(465, 220, 455, 230); 
  }
  
  rectMode(CORNER); noStroke(); fill(0, 50); rect(600, 100, 220, 380, 10);
  textFont(fonteUI); textAlign(CENTER, TOP); fill(corTextoPrincipal, 150); 
  text("USADAS", 710, 120);
  
  textAlign(LEFT, TOP); textFont(fonteBotoes);
  for (int i = 0; i < letrasAdivinhadas.length(); i++) {
    char letra = letrasAdivinhadas.charAt(i);
    float xPos = 630 + (i % 5) * 35;
    float yPos = 160 + (i / 5) * 40;
    
    if (palavraSecreta.indexOf(letra) == -1) fill(corErro);
    else fill(corTextoPrincipal, 100);
    text(letra, xPos, yPos);
  }
  
  if (!dicaComprada) {
    rectMode(CENTER);
    if (mouseSobre(710, 530, 180, 50)) fill(corDestaque1, 100); else fill(0, 100);
    stroke(corDestaque1); strokeWeight(2); rect(710, 530, 180, 50, 10);
    fill(corDestaque1); textFont(fonteUI); textAlign(CENTER, CENTER);
    text("DICA (-50)", 710, 528);
    
    if (!mensagemFeedback.equals("")) {
      if (millis() - tempoMensagem < 2000) { 
        fill(corErro);
        textFont(createFont("Arial", 16, true));
        text(mensagemFeedback, 710, 575); 
      } else {
        mensagemFeedback = "";
      }
    }
    
  } else {
    fill(corDestaque1); textFont(fonteDica); textAlign(CENTER, CENTER);
    text("💡 " + dicaAtual, width/2, 620);
  }

  noStroke(); textAlign(CENTER, CENTER); textFont(fontePalavra); fill(corTextoPrincipal);
  String palavraExibida = "";
  
  for (int i = 0; i < palavraSecreta.length(); i++) {
    char letraAtual = palavraSecreta.charAt(i);
    if (letrasAdivinhadas.indexOf(letraAtual) != -1) { 
      palavraExibida += letraAtual + " "; 
    } else { 
      palavraExibida += "_ "; 
    }
  }
  text(palavraExibida, width/2, 560);
}

void desenharSobreposicaoFimDeJogo() {
  rectMode(CORNER); fill(0, 220); rect(0, 0, width, height);
  textAlign(CENTER, CENTER);
  
  if (vitoria) { 
    fill(corAcerto); textFont(fonteTitulo); text("VOCÊ VENCEU! 🎉", width/2, height/2 - 50); 
  } else { 
    fill(corErro); textFont(fonteTitulo); text("GAME OVER!", width/2, height/2 - 80); 
    fill(corTextoPrincipal); textFont(fonteUI); text("A palavra era:", width/2, height/2 - 10);
    fill(corDestaque1); textFont(fontePalavra); text(palavraSecreta, width/2, height/2 + 40);
  }
  
  fill(corTextoPrincipal, 200); textFont(fonteUI); 
  text("Aperte [ENTER] para voltar ao Menu", width/2, height - 80);
}

void mousePressed() {
  if (estadoJogo == 0) {
    if (mouseSobre(width/2, 310, 350, 70)) iniciarPartida(1);
    if (mouseSobre(width/2, 400, 350, 70)) iniciarPartida(2);
    if (mouseSobre(width/2, 490, 350, 70)) iniciarPartida(3);
  } else if (estadoJogo == 1 && !dicaComprada) {
    if (mouseSobre(710, 530, 180, 50)) usarDica();
  }
}

boolean mouseSobre(float x, float y, float w, float h) {
  return (mouseX > x - w/2 && mouseX < x + w/2 && mouseY > y - h/2 && mouseY < y + h/2);
}

void usarDica() {
  if (pontuacaoTotal >= 50) {
    dicaComprada = true;
    pontuacaoTotal -= 50; 
    mensagemFeedback = "";
  } else {
    mensagemFeedback = "Pontos insuficientes!";
    tempoMensagem = millis(); 
  }
}

void keyPressed() {
  if (estadoJogo == 0) {
    if (key == '1') iniciarPartida(1);
    if (key == '2') iniciarPartida(2);
    if (key == '3') iniciarPartida(3);
    
  } else if (estadoJogo == 1) {
    char letraDigitada = Character.toUpperCase(key);
    
    if (letraDigitada >= 'A' && letraDigitada <= 'Z') {
      if (letrasAdivinhadas.indexOf(letraDigitada) == -1) {
        letrasAdivinhadas += letraDigitada;
        
        if (palavraSecreta.indexOf(letraDigitada) == -1) { 
          erros++; 
          pontuacaoTotal -= 20; 
          
          if (erros >= maxErros) {
            vitoria = false;
            estadoJogo = 2; 
          }
          
        } else { 
          pontuacaoTotal += 25; 
          
          boolean aindaFaltaLetra = false;
          for (int i = 0; i < palavraSecreta.length(); i++) {
            if (letrasAdivinhadas.indexOf(palavraSecreta.charAt(i)) == -1) {
              aindaFaltaLetra = true; 
              break;
            }
          }
          
          if (!aindaFaltaLetra) {
            vitoria = true;
            pontuacaoTotal += 150;
            estadoJogo = 2; 
          }
        }
      }
    }
  } else if (estadoJogo == 2) {
    if (keyCode == ENTER || keyCode == RETURN) estadoJogo = 0; 
  }
}
