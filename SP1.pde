class Team {
  String name;
  float x, y;

  Team(String name, float x, float y) {
    this.name = name;
    this.x = x;
    this.y = y;
  }

  void display() {
    text(name, x, y);
  }
}

class Group {
  String groupName;
  Team[] teams;

  Group(String groupName, String[] teamNames, float startX, float startY) {
    this.groupName = groupName;
    teams = new Team[teamNames.length];
    for (int i = 0; i < teamNames.length; i++) {
      teams[i] = new Team(teamNames[i], startX, startY + i * 30);
    }
  }

  void display() {
    fill(255, 255, 0);
    textSize(14);
    text("Group " + groupName, teams[0].x, teams[0].y - 20);
    
    fill(255);
    textSize(20);
    for (Team t : teams) {
      t.display();
    }
  }
}

Group[] groups = new Group[4];

void setup() {
  size(800, 400);
  background(0);
  textFont(createFont("Times New Roman", 16));
   textAlign(LEFT);
  
  
  groups[0] = new Group("A", new String[]{"Russia", "Saudi Arabia", "Egypt", "Uruguay"}, 50, 100);
  groups[1] = new Group("B", new String[]{"Portugal", "Spain", "Morocco", "Iran"}, 250, 100);
  groups[2] = new Group("C", new String[]{"France", "Australia", "Peru", "Denmark"}, 450, 100);
  groups[3] = new Group("D", new String[]{"Argentina", "Iceland", "Croatia", "Nigeria"}, 650, 100);
}

void draw() {
  background(0);
  for (Group g : groups) {
    g.display();
  }
}
