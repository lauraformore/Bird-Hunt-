//Librerias para el sonido y los gifs
import ddf.minim.*;
import gifAnimation.*;

//variable

int pantalla=0, an=10,h=10, vidas,m[][] = new int [32][32], modo,randoms[]=new int[51], tam, puntos=0,perroWidth , perroHeight, prob=3,pasar=4;
PImage titulo,fondo,tc,boton,corazon,game_ove, ladrillo, ajustes, musica, sonido, trofeo, cielogris, cielo, moneda, rata,flecha; 
PFont letra;
float segundos = 0,minutos = 0,perro=15,bolaY[] = new float[51],bolaX[] = new float[51],cX[] = new float[51],cY[]= new float [51],x , speed = 5, scaleX = 1, perroSize = 100 ,aspectRatio = 0.977;;
boolean ganar, cont, toggle1=true,toggle2=true,personalizado=false, change=false;
String usuario="", usuarioP1;
String[] puntaje,jugadores,tiempo;
Gif paloma, loro, buo, personaje, gameover, dog;  
Minim minim;
AudioPlayer musica1, moneda1, game_over, dogsong,corazonS ;

void setup(){
  //archivos cargados 
  puntaje= loadStrings("puntos.txt");
  jugadores=loadStrings("jugadores.txt");
  tiempo=loadStrings("tiempo.txt");
  flecha=loadImage("flecha1.png");
  tc=loadImage("tabla de contenidos.jpg");
  titulo= loadImage("titulo1.png");
  fondo = loadImage("Fondo.png");
  ajustes = loadImage("Configuracion.png");
  musica = loadImage("Musica.png");
  sonido = loadImage("Sonido.png");
  boton=loadImage("BotonMadera1.png");
  ladrillo = loadImage("BotonLadrillo.png"); 
  corazon=loadImage("corazon1.png");
  cielogris = loadImage("cielo_gris.png");
  cielo = loadImage("cielo.png");
  paloma = new Gif(this, "paloma.gif"); 
  loro = new Gif(this, "loro.gif") ;
  buo  = new Gif(this,"buo.gif") ;
  moneda = loadImage("moneda.png") ;
  gameover = new Gif (this, "gameover.gif" );
  trofeo = loadImage("Trofeo.png");
  letra=createFont("PixelSplitter-Bold.ttf",20);
  minim = new Minim(this);
  corazonS = minim.loadFile("corazon1.mp3",512);
  musica1 = minim.loadFile("Main Title - Banjo Kazooie.mp3", 512);
  moneda1 = minim.loadFile("moneda.mp3", 512);
  game_over = minim.loadFile("Game over.mp3", 512);
  dog = new Gif(this, "perro.gif");
  dogsong = minim.loadFile("dog.mp3", 512);
  x = width / 2;
  musica1.loop();
  fullScreen(); 
}
void draw(){
  //cambios necesasrios para la pantalla
  switch(pantalla){
  case 0:inicio();
    break;
  case 1:aviso();
    break;
  case 2: 
  modo=1;
  seleccion(2);
    break;
  case 3:juego(h,3);
     break;
  case 4: ajustes();
    break;
  case 5:finale();
    break;
  case 6:
  modo=2;
  seleccion(6);
    break;
  case 7: modalidad();
    break;
  case 8: personaje();
    break ;
  case 9: 
    modo=3;
    seleccion(9);
    break;
  case 10: 
    direccion(tam, randoms);
    juego(h,10);
    break;
  case 11:
    jugador();
    break;
  case 12:ranking();
    break;
  case 13:instrucciones();
    break;
  }
     x += speed;   // mascota del juego
  if (x < 0 || x > width) {
    speed *= -1;
    scaleX *= -1; // Invertimos la escala para voltear el GIF
  }
  
  perroWidth = dog.width;
  perroHeight = dog.height;

  // Dibujamos el GIF
  pushMatrix();
  translate(x, height *0.9);
  scale(scaleX * aspectRatio * 0.2, (perroSize / perroHeight) );
  image(dog, -dog.width/2, -dog.height/2) ;      
  popMatrix();
  dog.loop();
}
  
void inicio(){
  vidas=3;      //Al inicio del juego
  segundos=0;
  minutos=0;
  ganar=false;
  image(fondo,0,0,width, height);
  image(ajustes, width*0.93, height*0.02, ajustes.width/8, ajustes.height/8);
  if(mouseX > width*0.93 && mouseX < width*0.93+ajustes.width/8 && mouseY > height*0.02 && mouseY < height*0.02+ajustes.height/8){
    tint(100);
  }
  image(ajustes, width*0.93, height*0.02, ajustes.width/8, ajustes.height/8);
  noTint();
  textSize(130);
  fill(255, 255, 0);
  image(titulo,width*0.32,0);
  boton(width*0.35,height*0.48,width*0.3,height*0.3,"JUGAR",pantalla==0);
  boton(width*0.35,height*0.60,width*0.3,height*0.3,"INSTRUCCIONES",pantalla==0);
  boton(width*0.35,height*0.72,width*0.3,height*0.3,"SALIR",pantalla==0);
  game_over.rewind();
}
void instrucciones(){
image(tc,0,0,width,height);       //intrucciones pra el usuario
if(pasar==1 || pasar==2 ||pasar==3){
  if((dist(mouseX, mouseY,width*0.95,height*0.5) <= 50 )){
    tint(0);
  }else{
  noTint();
  }
  image(flecha,width*0.86,height*0.42,200,150);
}
boton(width*0.01,height*0.01-height*0.0415,width*0.2,height*0.3,"REGRESAR",pantalla==13);
}
void jugador(){ // Subrutina para llenar el campo nombre del jugador
  image(fondo,0,0,width, height);
  strokeWeight(5);
  stroke(222, 156, 58);
  fill(108,59,42);
  rect(width*0.3,height*0.375,width*0.4,height*0.1);
  fill(255);
  rect(width*0.4,height*0.4,width*0.275,height*0.05);
    fill(213,186,152);
  text("JUGADOR: ",width*0.35,height*0.425);
  fill(70);
  textAlign(LEFT);
  text(usuario,width*0.41,height*0.4375);
  textAlign(CENTER);
  boton(width*0.4,height*0.39,width*0.2,height*0.3,"CONFIRMAR",pantalla==11);
}
void aviso(){  // Subrutina para el estilo personalizado
  personalizado=true;
  image(fondo,0,0,width, height);
  strokeWeight(5);
  fill(108,59,42);
  stroke(222, 156, 58);
  rect(width*0.25,height*0.35,width*0.5,height*0.3,20);
  pushMatrix();
  translate(flecha.width, 0); 
  scale(-1, 1); 
  image(flecha,width*(0.05),height*0.384,40,40);
  image(flecha,width*(-0.1475),height*0.384,40,40);
  image(flecha,width*(-0.105),height*0.434,40,40);
  popMatrix();
  image(flecha,width*0.378,height*0.384,40,40);
  image(flecha,width*0.578,height*0.384,40,40);
  image(flecha,width*0.543,height*0.434,40,40);
  fill(222, 156, 58);
  textSize(70);
  textAlign(CENTER);  
  text("!!!PERSONALIZADO!!!",width*0.5,height*0.3);
  textSize(25);
  fill(213,186,152);
  text(h,width*0.365,height*0.42);
  text(an,width*0.565,height*0.42);
  text((prob+1)*10+"%",width*0.526,height*0.47);
  textAlign(LEFT);
  text("ANCHO: ",width*0.43,height*0.42);  
  text("ALTO: ",width*0.26,height*0.42);  
  //text("MODO ZEN: ",width*0.35,height*0.54);
    text("PORCENTAJE DE AVES: ",width*0.26,height*0.47);
    text("VIDAS",width*0.26,height*0.52);
    strokeWeight(3);
    if (change) { 
    fill(108,59,42);
    ellipse(width*0.337, height*0.5075, 20, 20); 
    fill(222, 156, 58);
    ellipse(width*0.337, height*0.5075, 10, 10); 
  } else {
    fill(108,59,42);
    ellipse(width*0.337, height*0.5075, 20, 20); 
  }
  boton(width*0.01,height*0.01-height*0.0415,width*0.2,height*0.3,"REGRESAR",pantalla==1);
  boton(width*0.425,height*0.45,width*0.15,height*0.3,"INICIAR",pantalla==1);
}

void personaje (){  //subrutina para elegir personaje
  image(fondo,0,0,width, height);
  boton(width*0.01,height*0.11-height*0.0415,width*0.2,height*0.3,"REGRESAR",pantalla==8);
 // boton(width*0.78,height*0.01-height*0.0415,width*0.2,height*0.3,"NEXT",pantalla==8);
 // falta
  elegir_personaje(width*0.03,height*0.3-height*0.000415,width*0.3,height*0.6, paloma); //paloma
  elegir_personaje(width*0.35,height*0.3-height*0.000415,width*0.3,height*0.6, buo); //buo
  elegir_personaje(width*0.67,height*0.3-height*0.000415,width*0.3,height*0.6, loro);  //loro
  
  
}

void elegir_personaje(float x, float y, float w, float h, Gif ejem) {  // subrutina para generar los botones de los personajes
      stroke(50);
      strokeWeight(2);
      float secondImageWidth = w * 0.9; 
      float secondImageHeight = h * 0.9; 
      float secondImageX = x + (w - secondImageWidth) / 2;
      float secondImageY = y + (h - secondImageHeight) / 2;
      image(ladrillo, x, y, w, h);
      ejem.noLoop();
      
      if (mouseX > x+width*0.02 && mouseX < x-width*0.02 + w && mouseY > y+height*0.05 && mouseY < y + h-height*0.07) {
         tint(100);
         image(ladrillo, x, y, w, h);
         noTint();
         image(cielo, secondImageX, secondImageY, secondImageWidth, secondImageHeight);
         image(ejem, secondImageX + secondImageWidth/2 - ejem.width/2, secondImageY + secondImageHeight/2 - ejem.height/2);
         ejem.loop(); 
      } else {
        image(cielogris, secondImageX, secondImageY, secondImageWidth, secondImageHeight);
      }
}

void juego(int h, int pl){  //logica del juego
  
  float a=(height*0.85)/h;
  float b=(height*0.85)/an;
  image(fondo,0,0,width, height);
  fill(222, 156, 58,100);
  stroke(222, 156, 58,80);
  if(mouseX >= width*0.5-height*0.85/2 && mouseX <= height*0.85+width*0.5-height*0.85/2 && mouseY >= height*0.075 && mouseY <= height*0.85+height*0.075){
    rata = loadImage("chuter.png") ;  //cambio del cursor
    rata.resize((int)a,(int)a);
    cursor(rata,10,10);
  }else{
  cursor(ARROW);
  }
  cont=true;
  if(modo==3){
  segundos-=0.11;
  }else{
  segundos+=0.11;
  }
  //Genera los minutos
  if (segundos >= 60) {
    segundos = 0;
    minutos++;
  }
  boton(width*0.01,height*0.01-height*0.0415,width*0.2,height*0.3,"MENU",pantalla==pl);
  
  fill(222, 156, 58,100);
  rectMode(CENTER);
  if(an==h){
  rect(width*0.5,height*0.5,height*0.85,height*0.85,10);
  }else{
  rect(width*0.5,height*0.5,height*0.85,height*0.85,10);
  }
  rectMode(CORNER);
  
  for(int i=1;i<h;i++){
     line(width*0.5-height*0.85/2,height*0.075+i*a,width*0.5+height*0.85/2,height*0.075+i*a);
  }
  for(int j=1;j<an;j++){
    line(width*0.5-height*0.85/2+j*b,height*0.075,width*0.5-height*0.85/2+j*b,height*0.925);
  }
  fill(222, 156, 58,200);
  for(int i=0;i<h;i++){
    for(int j=0;j<an;j++){
      if(m[j][i]==1){
        cont=false;
        ganar=false;
        if(modo==3){
           noStroke();
        image(personaje, width*0.5-height*0.85/2+b/10+j*b, height*0.075+a/15+i*a,b, a);
        personaje.loop();
        }
        if((segundos<5 || modo==1) && modo!=3){
        noStroke();
        image(personaje, width*0.5-height*0.85/2+b/10+j*b, height*0.075+a/15+i*a,b, a);
        personaje.loop(); 
        }
        stroke(222, 156, 58,200);
      }
      if(m[j][i]==0 && cont){
        ganar=true;
      }
    }
  }
  strokeWeight(5);
  fill(108,59,42);
  if(modo !=3){
    if((personalizado && change) || !personalizado ){
  ellipse(width*0.85+100,height*0.35,60,60);
  ellipse(width*0.85+20,height*0.35,60,60);
  ellipse(width*0.85-60,height*0.35,60,60); 
  for(int v=0; v<vidas;v++){
    image(corazon,width*0.848+80-v*80,height*0.325,45,45);
  }
    }
  }else{
    textSize(27);
    fill(222, 156, 60);
    text("CUENTA REGRESIVA",width*0.865,height*0.17);
  }
  fill(108,59,42);
  if(ganar || vidas==0 || (segundos<=0 && modo==3)){
    pantalla=5;
  }
  textSize(32);
  rect(width*0.79,height*0.215,width*0.15,height*0.07,10);
  rect(width*0.76,height*0.115,width*0.21,height*0.07,10);
  fill(213,186,152);
  text(String.format("%02d:%02d", (int) minutos, (int) segundos), width*0.86, height*0.25);
  text("Puntos: "+puntos*100,width*0.865,height*0.15);
}
void ajustes(){ // subrutina para modificar sonido
  background(255);
  tint(255, 128);
  image(fondo,0,0,width, height);
  
  stroke(78, 100, 128);
  strokeWeight(3);
  fill(102, 134, 177);
  rect(width*0.36, height*0.33, 382, 260,20); 
  fill(0);
  textSize(24);
  text("Ajustes", width*0.5, height*0.37);
  fill(130, 207, 213);
  rect(width*0.36+30, height*0.36+30, 322, 160,20);
  
  tint(255, 200);
  image(musica, width*0.38, height*0.39, musica.width/2, musica.height/2);
  image(sonido, width*0.37, height*0.465, sonido.width/2, sonido.height/2);
  
  fill(200);
  rect(width*0.50, height*0.44, 150, 30, 20);
  rect(width*0.50, height*0.54, 150, 30, 20);
  strokeWeight(0);
  fill(0);
  textSize(13);
  text("Efectos", width*0.475, height*0.465);
  text("Musica", width*0.475, height*0.56);
  if (toggle1) { 
    fill(0, 200, 0);
    ellipse(width*0.46+190, height*0.54+15, 28, 28);
    musica1.loop();
  } else {
    fill(200, 0, 0);
    ellipse(width*0.50+15, height*0.54+15, 28, 28);
    musica1.pause();
  }
  if (toggle2) { 
    fill(0, 200, 0);
    ellipse(width*0.46+190, height*0.44+15, 28, 28);
  } else {
    fill(200, 0, 0);
    ellipse(width*0.50+15, height*0.44+15, 28, 28);
  }
  boton(width*0.45, height*0.57, 150, 110,"Salir",pantalla==8);
  if(mouseX >  width*0.45 && mouseX < width*0.45+150 && mouseY > height*0.57 && mouseY < height*0.57+110){
    tint(100);
  }
  image(boton, width*0.45, height*0.57, 150, 110);
  text("Salir", width*0.45+150/2, height*0.57-5+110/2);
  noTint();
}
void finale(){  // pantalla final 
  image(fondo,0,0,width, height);
  boton(width*0.01,height*0.01-height*0.0415,width*0.2,height*0.3,"REGRESAR",pantalla==5);
  cursor(ARROW);
  fill(0);
  if(ganar){
    textSize(130);
    text("GANASTE!!",width*0.5,height*0.2);
    image(trofeo,width*0.6,height*0.63,ajustes.width, ajustes.height/1.5);
    textSize(40);
    fill(60);
    text("Tiempo:   "+int(minutos)+":"+int(segundos),width*0.5,height*0.5);
    text("Puntaje: "+puntos*100,width*0.5,height*0.7);
    //TERMINAR
    
    }else{
    background(0);
    fill(255);
    if(toggle1){
      musica1.pause();
      game_over.play();
    }
    textSize(130);
    text("Game over",width*0.5,height*0.2);
    textSize(40);
    text("Tiempo:   "+int(minutos)+":"+int(segundos),width*0.5,height*0.5);
    text("Puntaje: "+puntos*100,width*0.5,height*0.7);
    boton(width*0.65,height*0.75,width*0.35,height*0.35,"Jugar otra vez",pantalla==5);
  }
}
void ranking(){ // subrutina para la logica de los rankings
  image(fondo,0,0,width, height);
  
  fill(108,59,42);
  strokeWeight(5);
  stroke(222, 156, 58);
  for(int sa=0;sa<3;sa++){
    rect(width*0.025+sa*width*0.325,height*0.15,width*0.3,height*0.75);
    for(int as=0;as<10;as++){
      fill(222, 156, 58);
      text(as+1,width*0.037+sa*width*0.325,height*0.19+as*height*0.075);
      fill(108,59,42);
      line(width*0.025+sa*width*0.325,height*0.15+as*height*0.075,(sa+1)*width*0.325,height*0.15+as*height*0.075);  
    }
}
  fill(222, 156, 58);
  textSize(40);
  text("BASICO",width*0.175,height*0.1);
  text("MEMORIA",width*0.5,height*0.1);
  text("MOVIMIENTO",width*0.825,height*0.1);
for(int pu=11;pu>=2;pu--){
  textAlign(LEFT);
  fill(222, 156, 58);
  textSize(18);
  
  text(jugadores[pu],width*0.05,height*0.875-(pu-2)*height*0.075);  
  text(jugadores[pu+14],width*0.38,height*0.875-(pu-2)*height*0.075);
  text(jugadores[pu+27],width*0.7,height*0.875-(pu-2)*height*0.075);
  textAlign(CENTER);
  text(puntaje[pu],width*0.175,height*0.875-(pu-2)*height*0.075);
  text(tiempo[pu],width*0.29,height*0.875-(pu-2)*height*0.075);
  text(puntaje[pu+14],width*0.5,height*0.875-(pu-2)*height*0.075);
  text(tiempo[pu+14],width*0.62,height*0.875-(pu-2)*height*0.075);
  text(puntaje[pu+27],width*0.825,height*0.875-(pu-2)*height*0.075);
  text(tiempo[pu+27],width*0.94,height*0.875-(pu-2)*height*0.075);
}
boton(width*0.4,height*0.82,width*0.2,height*0.3,"REGRESAR",pantalla==12);
}
void seleccion(int p){ // subrutina para la seleccion del modo
  change=false;
  personalizado=false;
  puntos=0;
  vidas=3;
  segundos=0;
  minutos=0;
  for (int l = 0; l < 30; l++) {
     for (int j = 0; j < 30; j++) {
       m[l][j]=0;
     }
   }
 image(fondo,0,0,width, height);  
 
 textSize(150);
 fill(222, 156, 58);
 if(modo==1){
   text("BASICO",width*0.5,height*0.2);
 }else if(modo==2){
   text("MEMORIA",width*0.5,height*0.2);
 }else if(modo==3){
   
   text("MOVIMIENTO",width*0.5,height*0.3);
 }
 float pqs=1;
 if(modo==3){
   pqs=height*0.1;
 }
 boton(width*0.01,height*0.01-height*0.0415,width*0.2,height*0.3,"REGRESAR",pantalla==p);
 boton(width*0.35,height*0.25+pqs,width*0.3,height*0.3,"FACIL",pantalla==p);
 boton(width*0.35,height*0.37+pqs,width*0.3,height*0.3,"MEDIO",pantalla==p);
 boton(width*0.35,height*0.49+pqs,width*0.3,height*0.3,"AVANZADO",pantalla==p);
 if(modo!=3){
 boton(width*0.35,height*0.61,width*0.3,height*0.3,"PERSONALIZADO",pantalla==p);
 }
}
void modalidad(){ // subrutina para la el modo movil
  vidas=3;
  segundos=0;
  minutos=0;
  image(fondo,0,0,width, height);
  fill(222, 156, 58);
  textSize(100);
  text("MODALIDADES",width*0.5,height*0.3);
  boton(width*0.01,height*0.01-height*0.0415,width*0.2,height*0.3,"REGRESAR",pantalla==7);
  boton(width*0.05,height*0.4,width*0.3,height*0.3,"BASICO",pantalla==7);
  boton(width*0.35,height*0.4,width*0.3,height*0.3,"MEMORIA",pantalla==7);
  boton(width*0.65,height*0.4,width*0.3,height*0.3,"MOVIMIENTO",pantalla==7);
  boton(width*0.8,height*0.01-height*0.0415,width*0.2,height*0.3,"RANKING",pantalla==7);
}
void mousePressed() { // la funcion del cada click
   float perroLeft = x - perroWidth / 2 * (perroSize / perroHeight); // Ajusta para la nueva escala
  float perroRight = x + perroWidth / 2 * (perroSize / perroHeight);
  float perroTop = height - perroSize - perroHeight / 2 * (perroSize / perroHeight);
  float perroBottom = height - perroSize + perroHeight / 2 * (perroSize / perroHeight);

  if (mouseX >= perroLeft && mouseX <= perroRight && mouseY >= perroTop && mouseY <= perroBottom) {
    dogsong.rewind();
    dogsong.play();
  }
if (pantalla == 0) {
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.58 && mouseY <= height*0.658) {
      pantalla = 11; // 7 modos
    }else if(mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.7 && mouseY <= height*0.778){
      pantalla=13;
    }else if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.825 && mouseY <= height*0.8955) {
      System.exit(0);
    }else if(mouseX > width*0.93 && mouseX < width*0.93+ajustes.width/8 && mouseY > height*0.02 && mouseY < height*0.02+ajustes.height/8){
      pantalla = 4;
    }
    
  }else if (pantalla == 1) {
    float d = dist(mouseX, mouseY, width*0.337,height*0.5075);
    if (d <= 20) {
      change = !change;
    }
    if(dist(mouseX, mouseY,width*0.49,height*0.46) <= 15 && prob>0){
      prob=constrain(prob,prob-1,prob-1);
    }else if(dist(mouseX, mouseY,width*0.55,height*0.46) <= 15 && prob<9){
      prob=constrain(prob,prob+1,prob+1);
    }
     if(dist(mouseX, mouseY,width*0.34,height*0.41) <= 15 && h>3){
      h=constrain(h,h-1,h-1);
    }else if(dist(mouseX, mouseY,width*0.39,height*0.41) <= 15 && h<30){
      h=constrain(h,h+1,h+1);
    }if(dist(mouseX, mouseY,width*0.54,height*0.41) <= 15 && an>3){
      an=constrain(an,an-1,an-1);
    }else if(dist(mouseX, mouseY,width*0.59,height*0.41) <= 15 && an<30){
      an=constrain(an,an+1,an+1);
    }
    else if(mouseX >= width*0.45 && mouseX <= width*0.55 && mouseY >= height*0.55 && mouseY <= height*0.63){
          generadorMatriz(h,an);
          if(modo!=3){
          pantalla=3;
          }else{  
            tam=50;
            segundos=60;
            for(int iii=0; iii<tam;iii++){
              randoms[iii]=(int)random(4)+1;
              cX[iii]=0;
              cY[iii]=0;
              bolaX[iii]=(int)random(h)+1;
              bolaY[iii]=(int)random(h)+1;  
              m[(int)bolaX[iii]][(int)bolaY[iii]]=1;
            }
            pantalla=10;
          }
    }
  }else if(pantalla==2){
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.35 && mouseY <= height*0.428) {
      an=h=5;
      prob=3;
      generadorMatriz(5,5);
      pantalla=3;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.47 && mouseY <= height*0.548) {
      an=h=15;
      prob=3;
      generadorMatriz(15,15);
      pantalla = 3;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.59 && mouseY <= height*0.668) {
      an=h=30;
      prob=2;
      generadorMatriz(30,30);
      pantalla = 3;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.71 && mouseY <= height*0.788) {
      pantalla = 1;
    } 
  }else if(pantalla==4){
    if(mouseX > width*0.50 && mouseX < width*0.50 + 150 && mouseY > height*0.54 && mouseY < height*0.54+30){
      toggle1 = !toggle1;
    }else if(mouseX > width*0.50 && mouseX < width*0.50+150 && mouseY > height*0.44 && mouseY < height*0.44+30){
      toggle2 = !toggle2;
    }else if(mouseX > width*0.45 && mouseX < width*0.45+150){
      pantalla=0;
    }
    }else if(pantalla==6){
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.35 && mouseY <= height*0.428) {
      an=h=4;
      prob=2;
      generadorMatriz(4,4);
      pantalla=3;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.47 && mouseY <= height*0.548) {
      an=h=7;
      prob=3;
      generadorMatriz(7,7);
      pantalla = 3;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.59 && mouseY <= height*0.668) {
      an=h=10;
      prob=2;
      generadorMatriz(10,10);
      pantalla = 3;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.71 && mouseY <= height*0.788) {
      pantalla = 1;
    }
    
  }else if(pantalla==9){
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.45 && mouseY <= height*0.528) {
      an=h=5;  
      tam=10;
      segundos=10;
  
      for(int iii=1; iii<tam+1;iii++){
        randoms[iii]=(int)random(4)+1;
        cX[iii]=0;
        cY[iii]=0;
        bolaX[iii]=(int)random(h-1)+1;
        bolaY[iii]=(int)random(h-1)+1;
        m[(int)bolaX[iii]][(int)bolaY[iii]]=1;
      }
      pantalla=10;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.57 && mouseY <= height*0.648) {
      an=h=10;  
      tam=20;
      segundos=30;
      for(int iii=1; iii<=tam;iii++){
        randoms[iii]=(int)random(4)+1;
        cX[iii]=0;
        cY[iii]=0;
        bolaX[iii]=(int)random(h)+1;
        bolaY[iii]=(int)random(h)+1;  
        m[(int)bolaX[iii]][(int)bolaY[iii]]=1;
      }
      pantalla=10;
    }
    if (mouseX >= width*0.386 && mouseX <= width*0.618 && mouseY >= height*0.69 && mouseY <= height*0.768) {
      an=h=20;  
      tam=49;
      segundos=60;
      for(int iii=1; iii<=tam+1;iii++){
        randoms[iii]=(int)random(4)+1;
        cX[iii]=0;
        cY[iii]=0;
        bolaX[iii]=(int)random(h)+1;
        bolaY[iii]=(int)random(h)+1;  
        m[(int)bolaX[iii]][(int)bolaY[iii]]=1;
      }
      pantalla=10;
    }
  }else if(pantalla==3){
    
    float a=(height*0.85)/h;
    float b=(height*0.85)/an;
    if(modo==1){
    if(mouseX >= width*0.5-height*0.85/2 && mouseX <= height*0.85+width*0.5-height*0.85/2 && mouseY >= height*0.075 && mouseY <= height*0.85+height*0.075){
      for(int i=0;i<an;i++){
        for(int j=0;j<h;j++){
          if(m[i][j]==1 && mouseX>=width*0.5-height*0.85/2+b*i && mouseX<=width*0.5-height*0.85/2+b+b*i &&  mouseY >= height*0.075+a*j && mouseY<=height*0.075+a+a*j){
              burbujeo(m,i,j,h,a,an,b);
           }else if(m[i][j]==0 && mouseX>=width*0.5-height*0.85/2+b*i && mouseX<=width*0.5-height*0.85/2+b+b*i &&  mouseY >= height*0.075+a*j && mouseY<=height*0.075+a+a*j && ((personalizado && change) || !personalizado)){
             vidas--;
             corazonS.rewind();
             corazonS.play();
           }
        }
    }
  }
  }else if(modo==2){
    
    if(mouseX >= width*0.5-height*0.85/2 && mouseX <= height*0.85+width*0.5-height*0.85/2 && mouseY >= height*0.075 && mouseY <= height*0.85+height*0.075){
      if(segundos>=5){
      
      for(int i=0;i<an;i++){
        for(int j=0;j<h;j++){
          if(m[i][j]==1 && mouseX>=width*0.5-height*0.85/2+b*i && mouseX<=width*0.5-height*0.85/2+b+b*i &&  mouseY >= height*0.075+a*j && mouseY<=height*0.075+a+a*j){
              burbujeo(m,i,j,h,a,an,b);
           }else if(m[i][j]==0 && mouseX>=width*0.5-height*0.85/2+b*i && mouseX<=width*0.5-height*0.85/2+b+b*i &&  mouseY >= height*0.075+a*j && mouseY<=height*0.075+a+a*j && ((personalizado && change) || !personalizado)){ 
             vidas--;
              corazonS.rewind();
              corazonS.play();
           }
        }
      }
      }  
    }
  }
  }else if(pantalla==5){
    if(mouseX > width * 0.65 + width * 0.034 && mouseX < width * 0.65 - width * 0.034 + width * 0.35 && mouseY > height * 0.75 + height * 0.1 && mouseY < height * 0.75 + height * 0.35 - height * 0.12){
      pantalla = 7;
      musica1.rewind();  
      if(toggle1){
        musica1.loop();
      }
    }
  }else if(pantalla==7){
    if (mouseX >= width*0.085 && mouseX <= width*0.315 && mouseY >= height*0.5 && mouseY <= height*0.58) {
      pantalla = 2;
    }
    if (mouseX >= width*0.385 && mouseX <= width*0.617 && mouseY >= height*0.5 && mouseY <= height*0.58) {
      pantalla = 6;
    }
    if (mouseX >= width*0.685 && mouseX <= width*0.919 && mouseY >= height*0.5 && mouseY <= height*0.58) {
      pantalla = 9;
    }if(mouseX >= width*0.82 && mouseX <= width*0.98 && mouseY >= height*0.075 && mouseY <= height*0.15){
      pantalla=12;
    }
  } else if(pantalla==8) {
    if (mouseX >= width*0.032 && mouseX <= width*0.187 && mouseY >= height*0.175 && mouseY <= height*0.25) {
      pantalla=0;
    }
       if (mouseX > (width*0.03)+width*0.034 && mouseX < (width*0.03)-width*0.034 + (width*0.3) && mouseY > (height*0.3-height*0.000415)+height*0.1 && mouseY < (height*0.3-height*0.000415) + (height*0.6)-height*0.12) {
           pantalla = 7; 
           personaje = new Gif(this, "paloma.gif"); 
        }        
         if (mouseX > (width*0.35)+width*0.034 && mouseX < (width*0.35)-width*0.034 + (width*0.3) && mouseY > (height*0.3-height*0.000415)+height*0.1 && mouseY < (height*0.3-height*0.000415) + (height*0.6)-height*0.12) {
           pantalla = 7; 
           personaje =  new Gif(this,"buo.gif") ;
        }
         if (mouseX > (width*0.67)+width*0.034 && mouseX < (width*0.67)-width*0.034 + (width*0.3) && mouseY > (height*0.3-height*0.000415)+height*0.1 && mouseY < (height*0.3-height*0.000415) + (height*0.6)-height*0.12) {
           pantalla = 7; 
           personaje =  new Gif(this, "loro.gif") ;
        }
  }else if(pantalla==10){
    float a=(height*0.85)/h;
    float b=(height*0.85)/an;
    for(int i=0;i<an;i++){
        for(int j=0;j<h;j++){
          if(m[i][j]==1 && mouseX>=width*0.5-height*0.85/2+b*i && mouseX<=width*0.5-height*0.85/2+b+b*i &&  mouseY >= height*0.075+a*j && mouseY<=height*0.075+a+a*j){
              if(toggle2){
                moneda1.rewind();
                moneda1.play();
                image(moneda, (width*0.5-height*0.85/2-b/2+b*i), height*0.075+a*j ,b*2, a-10);
            }
              puntos++;
              m[i][j]=0; 
           }
        }
  }
  }else if(pantalla==11){
    try{
    if (!(usuario.substring(0,1).equals(" ")==true) && (mouseX >= width*0.423 && mouseX <= width*0.58 && mouseY >= height*0.49 && mouseY <= height*0.565)) {
      boton(width*0.4,height*0.39,width*0.2,height*0.3,"CONFIRMAR",pantalla==11);
      usuarioP1=usuario;
      pantalla=8;    
    }
    }catch(Exception e){
    }
  } else if (pantalla==12){
    if (mouseX >= width*0.42 && mouseX <= width*0.58 && mouseY >= height*0.93 && mouseY <= height*0.998) {
    pantalla=7;
    }
  } else if(pantalla==13){
    if(mouseX >= width*0.2 && mouseX <= width*0.3 && mouseY >= height*0.25 && mouseY <= height*0.45){
    tc=loadImage("menu.jpg");
    pasar=4;
    }else if(mouseX >= width*0.45 && mouseX <= width*0.55 && mouseY >= height*0.25 && mouseY <= height*0.45){
    tc=loadImage("ia.jpg");
    pasar=4;
    }else if(mouseX >= width*0.7 && mouseX <= width*0.8 && mouseY >= height*0.25 && mouseY <= height*0.45){
    tc=loadImage("j1.jpg");
    pasar=1;
    }else if(mouseX >= width*0.45 && mouseX <= width*0.55 && mouseY >= height*0.6 && mouseY <= height*0.8){
    tc=loadImage("rk.jpg");
    pasar=4;
    }else if(mouseX >= width*0.2 && mouseX <= width*0.3 && mouseY >= height*0.6 && mouseY <= height*0.8){
    tc=loadImage("ej.jpg");
    pasar=4;
    }else if(mouseX >= width*0.7 && mouseX <= width*0.8 && mouseY >= height*0.6 && mouseY <= height*0.8){
    tc=loadImage("mascota.jpg");
    pasar=4;
    }
    if(pasar==1){
      if((dist(mouseX, mouseY,width*0.95,height*0.5) <= 50 )){
        tc=loadImage("ep.jpg");
        pasar=2;
      }
     }
     else if(pasar==2){
      if((dist(mouseX, mouseY,width*0.95,height*0.5) <= 50 )){
        tc=loadImage("em.jpg");
        pasar=3;
      }
     }else if(pasar==3){
     if((dist(mouseX, mouseY,width*0.95,height*0.5) <= 50 )){
        tc=loadImage("em2.jpg");
        pasar=4;
      }
     }
    }
    if (mouseX >= width*0.032 && mouseX <= width*0.187 && mouseY >= height*0.075 && mouseY <= height*0.15) {
      if(pantalla==13){
        tc=loadImage("tabla de contenidos.jpg");
        if(pasar==0){
          pantalla=0;
        }
        pasar=0;
        
      }
      if(pantalla==7){
        pantalla=8;
      }
      if(pantalla==3){
        cursor(ARROW);
        pantalla=2;
      }
      if(pantalla==1){
        if(modo==1){
          pantalla=2;
        }
        if(modo==2){
          pantalla=6;
        }
        if(modo==3){
          pantalla=9;
        }
      }
      if(pantalla==2 || pantalla==6 || pantalla==9){
          pantalla=7;
      }
      if(pantalla==5){
        if(modo==1 && !personalizado){
          puntaje[0]=str(puntos*100);
          jugadores[0]=usuarioP1;
          tiempo[0]=int(minutos)+":"+int(segundos);
          ordenar(0,11);
          pantalla=2;
        }else if (modo==1 && personalizado){
          pantalla=2;
      }
      if(modo==2 && !personalizado){
          puntaje[14]=str(puntos*100);
          jugadores[14]=usuarioP1;
          tiempo[14]=int(minutos)+":"+int(segundos);
          ordenar(14,25);
          pantalla=6;
        }else if (modo==2 && personalizado){
          pantalla=6;
      }
      if(modo==3 && !personalizado){
          puntaje[27]=str(puntos*100);
          jugadores[27]=usuarioP1;
          tiempo[27]=int(minutos)+":"+int(segundos);
          ordenar(27,38);
          pantalla=9;
        }else if(modo==3 && personalizado){
        pantalla=9;
        }
      }
      if(pantalla==10){
        pantalla=9;
      }
  }
}

void keyPressed(){ // subrutina para llenar el campon del nombre del jugador
if(pantalla==11){
   if (key == BACKSPACE) {
      if (usuario.length() > 0) {
        usuario = usuario.substring(0,usuario.length() - 1);
      }
      } else if (((key >= 'a' && key <= 'z') || (key >= 'A' && key <= 'Z') || (key==' ') || (key >= '0' && key <= '9')) && usuario.length()<10 ) {
    usuario+=key;
  }
}
}
void generadorMatriz(int h,int an){ // subrutina para generar la matriz 
  
  for(int i=0;i<h;i++){
    for(int j=0;j<an;j++){           
      if(random(-1,9)<=prob){
        m[j][i]=1;
      }else{
        m[j][i]=0;
      }
    }
  }
}

void boton(float x, float y, float w, float h, String texto, boolean hover) { // subrutina para cada boton del programa
  if (hover && mouseX > x+width*0.034 && mouseX < x-width*0.034 + w && mouseY > y+height*0.1 && mouseY < y + h-height*0.12) {
    tint(100);
    fill(0);
  } else {
    noTint();
    fill(213,186,152);
  }
  image(boton,x, y, w, h); 
  noTint();
  textAlign(CENTER, CENTER);
  textFont(letra);
  text(texto, x+ w/2, y-5+h/2);
}
void ordenar(int in, int fi){ //subrutina para guardar los datos a la base de datos 
        for (int i=in ;i<fi;i++){
          int menorIndice = i;
          for (int j = i + 1; j < fi+1; j++) {
            if (Integer.parseInt(puntaje[j]) < Integer.parseInt(puntaje[menorIndice])) {
              menorIndice = j;
            }
          }
          String temp1 = puntaje[i];
          String temp2 = jugadores[i];
          String temp3 = tiempo[i];
          jugadores[i] = jugadores[menorIndice];
          puntaje[i] = puntaje[menorIndice];
          tiempo[i] = tiempo[menorIndice];
          puntaje[menorIndice] = temp1;
          jugadores[menorIndice]= temp2;
          tiempo[menorIndice]=temp3;
        }
      saveStrings("puntos.txt",puntaje);
      saveStrings("tiempo.txt",tiempo);
      saveStrings("jugadores.txt",jugadores);
}

//Fucion recursivo
int burbujeo(int m[][],int l,int b, int h,float a, int an, float re){
m[l][b]=0;
fill(0,120);
noStroke();
if(toggle2){
  moneda1.rewind();
  moneda1.play();
}
stroke(222, 156, 58,200);
if(l>0 && 1==m[l-1][b]){
  m[l-1][b]=burbujeo(m,l-1,b,h,a,an,re);
}
if(b>0 && 1==m[l][b-1]){
  m[l][b-1]=burbujeo(m,l,b-1,h,a,an,re);
}
if(1==m[l+1][b] && l<an-1){
  m[l+1][b]=burbujeo(m,l+1,b,h,a,an,re);
}
if(1==m[l][b+1] && b<h-1){
  m[l][b+1]=burbujeo(m,l,b+1,h,a,an,re);
}
image(moneda, (width*0.5-height*0.85/2-re/2+re*l), height*0.075+a*b ,re*2, a-10);
puntos++;
return 0;
}
int direccion(int ii, int[] randoms){
  if(ii>0){
  bolaX[ii]=constrain(bolaX[ii],0,tam);
  bolaY[ii]=constrain(bolaY[ii],0,tam);

  if(randoms[ii]==1){
       println("paso por 1");
       cY[ii]=0;
       cX[ii]+= mover(cX[ii],-1,ii);
       return direccion(ii-1, randoms);
    } if(randoms[ii]==2){
      println("paso por 2");
        cX[ii]=0;
       cY[ii]+= mover(cY[ii],1,ii);
       return direccion(ii-1, randoms);
    }if(randoms[ii]==3){
      println("paso por 3");
      cY[ii]=0;
      cX[ii]+= mover(cX[ii],1,ii);
      return direccion(ii-1, randoms);
    }if(randoms[ii]==4) {
      println("paso por 4");
      cX[ii]=0;
      cY[ii]+= mover(cY[ii],-1,ii);
      return direccion(ii-1, randoms);
    }
  }
    return 0;
  }
  
  

float mover(float p,int L, int i){
  if(p<=1 && L==1 ){
    if((p==cX[i]) && p==1 && bolaX[i]+1<h && m[(int)bolaX[i]][(int)bolaY[i]]==1  && m[(int)bolaX[i]+1][(int)bolaY[i]]!=1){
      m[(int)bolaX[i]][(int)bolaY[i]]=0;
      bolaX[i]++;
      m[(int)bolaX[i]][(int)bolaY[i]]=1;
    }
    else if(p==cY[i] && p==1 && bolaY[i]+1<h && m[(int)bolaX[i]][(int)bolaY[i]]==1 && m[(int)bolaX[i]][(int)bolaY[i]+1]!=1){
      m[(int)bolaX[i]][(int)bolaY[i]]=0;
      bolaY[i]++;
      m[(int)bolaX[i]][(int)bolaY[i]]=1;
    }
    return 1*L;
  } if(p>=-1 && L==-1){
    if(p==cX[i] && p==-1 && bolaX[i]-1 != -1 && m[(int)bolaX[i]][(int)bolaY[i]]==1 && m[(int)bolaX[i]-1][(int)bolaY[i]]==0){
      m[(int)bolaX[i]][(int)bolaY[i]]=0;
      bolaX[i]--;
      m[(int)bolaX[i]][(int)bolaY[i]]=1;
    }
    if((p==cY[i]) && p==-1 && bolaY[i]-1!=-1 && m[(int)bolaX[i]][(int)bolaY[i]]==1  && m[(int)bolaX[i]][(int)bolaY[i]-1]!=1){
      m[(int)bolaX[i]][(int)bolaY[i]]=0;
      bolaY[i]--;
      m[(int)bolaX[i]][(int)bolaY[i]]=1;
    }
    return 1*L;
  }
  for(int iv=0;iv<tam;iv++){
  randoms[iv]=(int)random(4)+1;
}
  return 0;
  }
