
// Enda Tong| 26 Aug 2026| timeline

void setup() {
  size(1100, 400);//is extended so that people can see the full description text box
  background(128);
}

void draw() {
  background(128);
  //tittle information
  textSize(40);
  textAlign(CENTER);
  text("Computer History Timeline", width/2, 50);
  textSize(20);
  text("By Enda Tong", width/2, 70);

  //render timeline
  strokeWeight(2);
  line(50, 250, 875, 250);
  textSize(20);
  text("1800", 50, 230);
  line(50, 245, 50, 255);
  text("2010", 875, 230);
  line(875, 245, 875, 255);
  text("1940", 200, 230);
  line(200, 245, 200, 255);
  text("1970", 400, 230);
  line(400, 245, 400, 255);
  text("1980", 600, 230);
  line(600, 245, 600, 255);
  text("1990", 700, 230);
  line(700, 245, 700, 255);
  text("2000", 800, 230);
  line(800, 245, 800, 255);

  // 8 timeline events
  timeLineEvent(150, 175, "Analytical Engine", "a proposed general purpose computer 1837", true);
  timeLineEvent(250, 325, "ENIAC", "The worlds first programmable electronic digital copmuter 1946", false);
  timeLineEvent(350, 175, "Transistor", "a tiny semiconducter device used to switch or amplify signals and power 1947", true);
  timeLineEvent(450, 325, "Floppy Disc", "a type of removable magnetic storage medium 1971", false);
  timeLineEvent(550, 175, "Apple 1", "8-bit personal computer 1976", true);
  timeLineEvent(650, 325, "World Wide Web", "a global system of interconnected web pages and documents 1989", false);
  timeLineEvent(750, 175, "Google", "first seach engine that used full text content 1998", true);
  timeLineEvent(850, 325, "Iphone", "Launched in 2007 changed what phones look like", false);
}

void timeLineEvent(int x, int y, String title, String descr, boolean top) { //used ai for this stuff got a bit confused understand it now though
  rectMode(CENTER);
  textAlign(CENTER, CENTER);

  // 1. Default color is gray (99)
  int boxColor = 110;
    // 2. Change color and show description ONLY if mouse is hovering
  if (mouseX >= x - 75 && mouseX <= x + 75 && mouseY >= y - 15 && mouseY <= y + 15) {
    boxColor = 180;// changes the color of the event box


    // Draw description text directly at the mouse position
    rectMode(CORNER);
    fill(255, 255, 200);
    stroke(0);
    rect(x -10, y + 15, textWidth(descr)+5, 25);//makes descr box same size/length as the description
    fill(0);
    textAlign(LEFT, TOP);
    textSize(12);
    text(descr, x-5, y+20);
  }



  // 3. Draw the main event box and title (Runs only once!)
  if (top == true) {
    line(x, y, x, y+75);
  } else {
    line(x, y, x, y-75);
  }
  rectMode(CENTER);
  fill(boxColor);
  stroke(0);
  rect(x, y, 150, 30, 30);
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(14);
  text(title, x, y);
  
}
/*
 Method
 timeLineEvent
 Parameter
 string title
 Argument
 line 22
 modification
 the event box changes color to a lighter grey
 */
