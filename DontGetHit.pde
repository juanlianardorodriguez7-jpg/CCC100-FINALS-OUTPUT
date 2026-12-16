
int gameState = 0;

int playerX = 300;
int playerY = 520;

int score = 0;
int lives = 3;

int asteroidCount = 8;

float[] asteroidX = new float[asteroidCount];
float[] asteroidY = new float[asteroidCount];
float[] asteroidSpeed = new float[asteroidCount];

boolean left, right, up, down;

int startTime;

void setup() {
  size(600, 600);
  smooth();
  resetGame();
}

void draw() {
  background(5, 8, 25);

  drawStars();

  if (gameState == 0) {
    drawMenu();
  } 
  else if (gameState == 1) {
    playGame();
  } 
  else if (gameState == 2) {
    drawGameOver();
  }
}

void drawStars() {
  fill(255);
  noStroke();

  for (int i = 0; i < 60; i++) {
    float x = (i * 97) % width;
    float y = (i * 53) % height;
    ellipse(x, y, 2, 2);
  }
}

void drawMenu() {
  fill(0, 220, 255);
  textAlign(CENTER);
  textSize(40);
  text("DON'T GET HIT!", 300, 200);

  fill(255);
  textSize(20);
  text("SPACE SURVIVAL", 300, 250);

  textSize(16);
  text("Dodge the falling asteroids!", 300, 320);
  text("Use ARROW KEYS to move", 300, 350);

  fill(0, 220, 255);
  textSize(22);
  text("PRESS ENTER TO PLAY", 300, 430);
}

void resetGame() {
  playerX = 300;
  playerY = 520;

  score = 0;
  lives = 3;

  startTime = millis();

  for (int i = 0; i < asteroidCount; i++) {
    asteroidX[i] = random(width);
    asteroidY[i] = random(-600, 0);
    asteroidSpeed[i] = random(2, 4);
  }
}

void playGame() {

  score = (millis() - startTime) / 1000;

  // PLAYER MOVEMENT

  if (left) playerX -= 5;
  if (right) playerX += 5;
  if (up) playerY -= 5;
  if (down) playerY += 5;

  playerX = constrain(playerX, 15, width - 15);
  playerY = constrain(playerY, 15, height - 15);

  // DRAW PLAYER

  fill(0, 220, 255);
  stroke(255);
  ellipse(playerX, playerY, 30, 30);
  noStroke();

  // UPDATE ASTEROIDS

  for (int i = 0; i < asteroidCount; i++) {

    asteroidY[i] += asteroidSpeed[i] + score * 0.02;

    fill(140, 140, 150);
    ellipse(asteroidX[i], asteroidY[i], 35, 35);

    // COLLISION DETECTION

    float distance = dist(
      playerX, playerY,
      asteroidX[i], asteroidY[i]
    );

    if (distance < 30) {
      lives--;

      asteroidY[i] = -50;
      asteroidX[i] = random(width);

      if (lives <= 0) {
        gameState = 2;
      }
    }

    // RESET ASTEROID

    if (asteroidY[i] > height + 30) {
      asteroidY[i] = random(-200, -40);
      asteroidX[i] = random(width);
    }
  }

  // DISPLAY INFORMATION

  fill(255);
  textAlign(LEFT);
  textSize(18);

  text("SCORE: " + score, 20, 30);
  text("LIVES: " + lives, 20, 60);
}

void drawGameOver() {
  fill(255, 60, 60);
  textAlign(CENTER);

  textSize(42);
  text("GAME OVER", 300, 240);

  fill(255);
  textSize(24);
  text("FINAL SCORE: " + score, 300, 300);

  fill(0, 220, 255);
  textSize(20);
  text("PRESS ENTER TO RESTART", 300, 380);
}

void keyPressed() {

  if (gameState == 0 || gameState == 2) {
    if (key == ENTER || key == RETURN) {
      resetGame();
      gameState = 1;
    }
  }

  if (keyCode == LEFT) left = true;
  if (keyCode == RIGHT) right = true;
  if (keyCode == UP) up = true;
  if (keyCode == DOWN) down = true;
}

void keyReleased() {
  if (keyCode == LEFT) left = false;
  if (keyCode == RIGHT) right = false;
  if (keyCode == UP) up = false;
  if (keyCode == DOWN) down = false;
}
