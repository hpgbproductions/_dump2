int WINDOW_SIZE = 1024;

float GRADIENT_FLATNESS = 3;

int NUM_RAYS = 20;

int RAY_MIN_X = -200;
int RAY_MAX_X = 1200;

float RAY_MAX_WIDTH = 200;
float RAY_MAX_STRENGTH = 50;

float RAY_MIN_WIDTH = 2;
float RAY_MIN_STRENGTH = 1;

PGraphics gradient;

void settings()
{
  size(WINDOW_SIZE, WINDOW_SIZE);
}

void setup()
{
  noLoop();
}

void draw()
{
  background(0);
  loadPixels();
  
  for (int i = 0; i < NUM_RAYS; i++)
  {
    int centerX = (int)random(RAY_MIN_X, RAY_MAX_X);
    float distance = random(0.0, 1.0);
    
    int rayWidth = (int)lerp(RAY_MAX_WIDTH, RAY_MIN_WIDTH, distance);
    int rayStrength = (int)lerp(RAY_MAX_STRENGTH, RAY_MIN_STRENGTH, distance);
    
    drawRay(centerX, rayWidth, rayStrength);
    
    println("[" + i + "]: " + centerX + ", " + rayWidth + ", " + rayStrength);
  }
  
  updatePixels();
  save("out.png");
}

void drawRay(int rayCenterX, int rayWidth, int rayStrength)
{
  for (int y = 0; y < height; y++)
  {
    for (int i = 0; i < rayWidth/2; i++)
    {
      float brightness01 = 1 - pow((float)i / (rayWidth/2), GRADIENT_FLATNESS);
      int brightness = round(brightness01 * rayStrength);
      int colorNum = brightness + brightness*256 + brightness*256*256;
      
      int x1 = rayCenterX - 1 - i;
      int x2 = rayCenterX + i;
      
      if (x1 >= 0 && x1 < width)
      {
        pixels[y * width + x1] += colorNum;
      }
      
      if (x2 >= 0 && x2 < width)
      {
        pixels[y * width + x2] += colorNum;
      }
    }
  }
}

void keyPressed()
{
  if (key == ENTER || key == RETURN)
  {
    redraw();
  }
}
