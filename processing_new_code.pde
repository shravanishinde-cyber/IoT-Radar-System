import processing.serial.*;
import java.awt.Toolkit;

Serial myPort;

String data = "";
float angle = 0;
float distance = 0;
int lastBeepTime = 0;

void setup() {
  size(1200, 700);
  smooth();

  myPort = new Serial(this, "COM5", 9600); // CHANGE PORT
  myPort.bufferUntil('.');
}

void draw() {
  background(0);

  // Move origin to bottom center
  translate(width/2, height - 50);

  drawRadarBase();
  drawSweep();
  drawDetectionArea();
  drawText();
}

// -------- SERIAL --------
void serialEvent(Serial myPort) {
  data = myPort.readStringUntil('.');

  if (data != null) {
    data = data.substring(0, data.length()-1);

    int commaIndex = data.indexOf(',');

    if (commaIndex != -1) {
      angle = float(data.substring(0, commaIndex));
      distance = float(data.substring(commaIndex + 1));
    }
  }
}

// -------- RADAR BASE --------
void drawRadarBase() {
  stroke(0, 255, 0);
  strokeWeight(2);
  noFill();

  arc(0, 0, 1000, 1000, PI, TWO_PI);
  arc(0, 0, 800, 800, PI, TWO_PI);
  arc(0, 0, 600, 600, PI, TWO_PI);
  arc(0, 0, 400, 400, PI, TWO_PI);

  for (int i = 0; i <= 180; i += 30) {
    float x = 500 * cos(radians(i));
    float y = -500 * sin(radians(i)); // already correct
    line(0, 0, x, y);
  }
}

// -------- GREEN SWEEP --------
void drawSweep() {
  pushMatrix();
  scale(1,-1);
  noStroke();
  fill(0, 255, 0, 80);

  float sweepWidth = 30;

  // 🔥 FIX: invert angle for upward rotation
  arc(0, 0, 1000, 1000,
      radians( angle - sweepWidth),
      radians( angle));
      popMatrix();
}

// -------- RED DETECTION --------
void drawDetectionArea() {
  if (distance < 40) {
    float r = distance * 10;
    pushMatrix();
    scale(1,-1);

    fill(255, 0, 0, 150);
    noStroke();

    // 🔥 FIX: invert angle here also
    arc(0, 0, r*2, r*2,
        radians( angle - 20),
        radians(angle));
        popMatrix();
        if (millis()-lastBeepTime >300){
          Toolkit.getDefaultToolkit().beep();
          lastBeepTime = millis();
        }
  }
}

// -------- TEXT --------
void drawText() {
  fill(0, 255, 0);
  textSize(20);

  text("Angle: " + int(angle), -550, -600);
  text("Distance: " + int(distance) + " cm", -550, -570);

  textSize(28);
  text("RADAR SYSTEM", -100, -650);
}
