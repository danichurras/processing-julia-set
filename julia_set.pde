float scale = 2.5;
int maxIterations = 100;

void setup() {
  size(640, 480);
  pixelDensity(1);
  colorMode(HSB, 255);
}


void draw() {
  background(0);
  loadPixels();
  float ca = map(mouseX, 0, width, -1, 1);
  float cb = map(mouseY, 0, height, -1, 1);
  for (int i = 0; i < width; i++) {
    for (int j = 0; j < height; j++) {

      float a = map(i, 0, width, -scale, scale);
      float b = map(j, 0, height, -scale, scale);


      //float ca = a;
      //float cb = b;


      int n = 0;
      int z = 0;

      while (n < maxIterations) {
        float aa = a*a - b*b;
        float bb = 2 * a * b;

        a = aa + ca;
        b = bb + cb;

        if (abs(a+b) > 16) {
          break;
        }
        n++;
      }

      float bright = map(n, 0, maxIterations, 0, 255);
      if (n == maxIterations)
        bright = 0;

      int pix = i + j * width;
      pixels[pix] = color(bright, 255, 255);
    }
  }



  updatePixels();
}


void mouseWheel(MouseEvent event) {
  float e = event.getCount();
  if (e < 0) {
    scale -= 0.1;
  } else {
    scale += 0.1;
  }
}
