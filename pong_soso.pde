float pilotaX, pilotaY;
float velocitatX = 1.2;
float velocitatY = 1;
float raquetaY;

void setup() {
  size(600, 400);
  rectMode(CENTER);
  pilotaX = width / 2;
  pilotaY = height / 2;
}

void draw() {
  background(0);

  // Crea la pilota i mou-la
  pilotaX += velocitatX;
  pilotaY += velocitatY;
  ellipse(pilotaX, pilotaY, 20, 20);

  // Crea i mou la raqueta (seguint el ratolí)
  raquetaY = constrain(mouseY, 40, height - 40);
  rect(30, raquetaY, 15, 80);

  // Rebota la pilota al topar amb les parets
  if (pilotaY < 10 || pilotaY > height - 10) {
    velocitatY *= -1;
  }
  if (pilotaX > width - 10) {
    velocitatX *= -1;
  }

  // Rebota la pilota al topar amb la raqueta
  if (pilotaX < 47 && abs(pilotaY - raquetaY) < 10) {
    velocitatX = abs(velocitatX); // Ensures ball always moves right
  }

  // Si la pilota s'escapa, torna a començar
  if (pilotaX < 0) {
    pilotaX = width / 2;
    pilotaY = height / 2;
  }
}
