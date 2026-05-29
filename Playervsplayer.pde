// 1. Updated variable name
PImage[] aiCardImgs = new PImage[5];
PImage leftArrowImg, rightArrowImg, start2Img; 
int aiCardIndex = 0;


int leftArrX  = 400,  leftArrY  = 250, arrW = 60, arrH = 70;
int rightArrX = 620, rightArrY = 250;
float start2BtnX = 550, start2BtnY = 520, start2BtnW = 160, start2BtnH = 80; 

void setupPlayerVsAI() {
  aiBg = new Gif(this, "front.gif"); 
  aiBg.loop(); // Siguraduhin na naka-loop
  aiBg.play(); // Ito ang nagpapatakbo sa animation
  
  aiCardImgs[0] = loadImage("eagleAI.png");
  aiCardImgs[1] = loadImage("chickenAI.png");
  aiCardImgs[2] = loadImage("ratAI.png");
  aiCardImgs[3] = loadImage("carabaoAI.png");
  aiCardImgs[4] = loadImage("cockroachAI.png");

  leftArrowImg  = loadImage("leftarrow.png"); 
  rightArrowImg = loadImage("rightarrow (3).png");
  
  // 2. Updated loader to use "start2.png"
  start2Img = loadImage("start2.png"); 
}


void drawPlayerVsAIScreen() {
  // 1. I-draw muna ang background GIF (hindi kailangan ng scaling dahil 800x600 ang size nito)
  if (aiBg != null) {
    imageMode(CORNER);
    image(aiBg, 0, 0, width, height);
  }
  
  // 2. Ngayon, i-draw ang mga elements na kailangan ng scale
  pushMatrix();
  scale(scaleW, scaleH);
  
  // I-draw ang card
  imageMode(CENTER);
  if (aiCardImgs[aiCardIndex] != null) {
    image(aiCardImgs[aiCardIndex], 400, 300, 800, 600);
  }
  
  // I-draw ang arrows at start button (Siguraduhin na ang coordinates ay tama base sa scale)
  imageMode(CORNER);
  if (leftArrowImg != null) image(leftArrowImg, leftArrX, leftArrY, arrW, arrH);
  if (rightArrowImg != null) image(rightArrowImg, rightArrX, rightArrY, arrW, arrH);
  
  imageMode(CENTER);
  if (start2Img != null) {
    image(start2Img, start2BtnX, start2BtnY, start2BtnW, start2BtnH);
  }
  
  popMatrix();
}

void mousePressedPlayerVsAI() {
  float mouseX_scaled = mouseX / scaleW;
  float mouseY_scaled = mouseY / scaleH;
  
  if (mouseX_scaled >= leftArrX && mouseX_scaled <= leftArrX + arrW &&
      mouseY_scaled >= leftArrY && mouseY_scaled <= leftArrY + arrH) {
    aiCardIndex = (aiCardIndex - 1 + 5) % 5;
  }
  else if (mouseX_scaled >= rightArrX && mouseX_scaled <= rightArrX + arrW &&
           mouseY_scaled >= rightArrY && mouseY_scaled <= rightArrY + arrH) {
    aiCardIndex = (aiCardIndex + 1) % 5;
  }
  else if (mouseX_scaled >= start2BtnX - start2BtnW/2 && mouseX_scaled <= start2BtnX + start2BtnW/2 &&
           mouseY_scaled >= start2BtnY - start2BtnH/2 && mouseY_scaled <= start2BtnY + start2BtnH/2) {
    gameState = 3; // Switch to the During Game screen
  }
}
