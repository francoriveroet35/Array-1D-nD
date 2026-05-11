int cantidad = 10;
float barras[] = new float[cantidad];
float anchoBarra;

void setup(){
  size(800,600);
  
  anchoBarra = width / cantidad;
  
  for(int i=0; i<cantidad; i++){
    barras[i] = height/2;
  }
}

void draw(){
  background(255);
  
  int indice = int(mouseX / anchoBarra);
  
  if(mousePressed && indice >=0 && indice < cantidad){
    
    barras[indice] = height - mouseY;
    barras[indice] = constrain(barras[indice], 0, height);
  }
  
  for(int i=0; i<cantidad; i++){
  float x = i * anchoBarra;
    
    fill(40);
    rect(x, height - barras[i], anchoBarra - 5, barras[i]);
  }
}
