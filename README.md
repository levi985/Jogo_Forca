# Jogo da Forca em Processing

Fiz este projeto como um desafio prático de desenvolvimento de jogos. É um Jogo da Forca clássico, feito no ambiente Processing, que inclui sistema de pontuação, diferentes categorias de palavras e um sistema de dicas para quando a coisa ficar difícil.

---

## Como rodar o jogo

Para abrir e jogar, precisas de ter o Processing instalado.

1. Descarrega o ficheiro `JogoForca.pde`.
2. Abre o ficheiro no Processing.
3. Clica no botão de **Play** (no canto superior esquerdo) e a janela do jogo vai abrir-se.

---

## Como funciona

O jogo funciona tanto pelo rato como pelo teclado.

### No Menu

Podes escolher o tema clicando nos botões ou simplesmente carregando nas teclas **1, 2 ou 3**:

- **1:** Filmes Clássicos 🎬  
- **2:** Jogos Famosos 🎮  
- **3:** Países do Mundo 🌎  

---

### Durante a partida

- **Chutes:** Basta carregar na letra no teclado. O jogo aceita maiúsculas e minúsculas.  
- **Dica:** Se estiveres com dificuldades, clica no botão **DICA**.  
  - ⚠️ Cada dica custa **50 pontos**.  
  - Se não tiveres pontos suficientes, o jogo avisa.  
- **Final:** Quando ganhares ou perderes, carrega em **ENTER** para voltares ao menu e jogares de novo.

---

## Pontuação

A lógica de pontos é simples:

- ✔️ Acertou na letra: **+25 pontos**  
- ❌ Errou na letra: **-20 pontos**  
- 🏆 Completou a palavra: **+150 pontos (bónus)**  
- 💡 Pediu dica: **-50 pontos**

---

## Detalhes do projeto

- **Gráficos:** Tudo foi desenhado via código (retângulos, elipses e linhas). Nada de imagens externas.  
- **Base de Dados:** As palavras e dicas estão guardadas em matrizes (arrays bidimensionais) dentro do código.  
- **Lógica:** O jogo corre num loop constante que verifica os inputs do jogador em tempo real.  

---

Projeto desenvolvido para a cadeira de **Desenvolvimento de Games**.
