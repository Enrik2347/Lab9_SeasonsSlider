import processing.sound.*;

PImage[][] seasons = new PImage[4][5];
SoundFile[] music = new SoundFile[4];
PFont font;

String[] seasonNames = {"Зима", "Весна", "Літо", "Осінь"};
String[] audioFiles = {"zima.mp3", "vesna.mp3", "lito.mp3", "osin.mp3"};
String[][] imageFiles = {
    {"zima1.jpg", "zima2.jpg", "zima3.jpg", "zima4.jpg", "zima5.jpg"},
    {"vesna1.jpg", "vesna2.jpg", "vesna3.jpg", "vesna4.jpg", "vesna5.jpg"},
    {"lito1.jpg", "lito2.jpg", "lito3.jpg", "lito4.jpg", "lito5.jpg"},
    {"osin1.jpg", "osin2.jpg", "osin3.jpg", "osin4.jpg", "osin5.jpg"}
};

String[] poems = {
    "Зима вразює білогою сорожею,\nМорозний витер стіляє вікною.\nСніг kryє землю пухнастою пеллю,\nІ ніч на небі щасливою співає.",
    "Весна прокидає природу зі сну,\nКвіти цвітуть, і сонце согріває.\nПташки співають, і все оживає,\nКрасивими кольорами все навколо.",
    "Літо здійснює мрії у цвіт,\nСонце пече, і вода в рідках грає.\nДіти сміються, і все легко,\nТеплий ветер у волосся зачіпає.",
    "Осінь прикрашає ліс у золоті,\nЛистя падає, і вітром кружить.\nДні скорочуються, і ніч довша,\nА в воздуші пахне сухим листям."
};

int currentSeason = 0;
int currentSlide = 0;
long lastSlideTime = 0;
int slideInterval = 3000;
boolean isPaused = false;
float poemY = 700;

Button[] seasonButtons = new Button[4];
Button pauseBtn;

void setup() {
    size(900, 700);
    font = createFont("Arial", 16);
    textFont(font);

    for (int s = 0; s < 4; s++) {
        music[s] = new SoundFile(this, audioFiles[s]);
        for (int i = 0; i < 5; i++) {
            seasons[s][i] = loadImage(imageFiles[s][i]);
            seasons[s][i].resize(400, 300);
        }
    }

    int btnW = 100;
    int btnH = 40;
    int btnY = height - 60;
    int gap = 15;
    int startX = (width - 4 * btnW - 3 * gap) / 2;

    for (int i = 0; i < 4; i++) {
        seasonButtons[i] = new Button(startX + i * (btnW + gap), btnY, btnW, btnH, seasonNames[i], color(100, 150, 200));
    }
    pauseBtn = new Button(width - 150, 20, 130, 40, "Пауза / Старт", color(200, 100, 100));

    music[0].loop();
}

void draw() {
    background(240);

    fill(0);
    textFont(font, 24);
    textAlign(CENTER);
    text("Інтерактивний слайдер «Пори року»", width / 2, 40);

    textFont(font, 18);
    text("Пора року: " + seasonNames[currentSeason], width / 2, 80);

    if (!isPaused && millis() - lastSlideTime > slideInterval) {
        currentSlide = (currentSlide + 1) % 5;
        lastSlideTime = millis();
    }

    image(seasons[currentSeason][currentSlide], width / 2 - 200, height / 2 - 150);

    textFont(font, 16);
    textAlign(LEFT);
    text("Слайд " + (currentSlide + 1) + " із 5", 20, height - 40);

    textAlign(CENTER);
    textFont(font, 14);
    fill(80);
    String[] poemLines = poems[currentSeason].split("\n");
    for (int i = 0; i < poemLines.length; i++) {
        text(poemLines[i], width / 2, poemY + i * 25);
    }
    poemY -= 0.5f;
    if (poemY < -poemLines.length * 25) {
        poemY = height;
    }

    for (int i = 0; i < 4; i++) {
        if (i == currentSeason) {
            seasonButtons[i].c = color(0, 200, 0);
        } else {
            seasonButtons[i].c = color(100, 150, 200);
        }
        seasonButtons[i].display();
    }
    pauseBtn.display();
}

void mousePressed() {
    for (int i = 0; i < 4; i++) {
        if (seasonButtons[i].isPressed()) {
            music[currentSeason].stop();
            currentSeason = i;
            currentSlide = 0;
            lastSlideTime = millis();
            if (!isPaused) {
                music[i].loop();
            }
            pauseBtn.label = isPaused ? "Старт" : "Пауза / Старт";
            return;
        }
    }

    if (pauseBtn.isPressed()) {
        isPaused = !isPaused;
        if (isPaused) {
            music[currentSeason].pause();
            pauseBtn.label = "Старт";
        } else {
            music[currentSeason].loop();
            pauseBtn.label = "Пауза / Старт";
        }
    }
}

class Button {
    int x, y, w, h;
    String label;
    color c;

    Button(int x, int y, int w, int h, String label, color c) {
        this.x = x;
        this.y = y;
        this.w = w;
        this.h = h;
        this.label = label;
        this.c = c;
    }

    void display() {
        fill(c);
        rect(x, y, w, h, 8);
        fill(255);
        textAlign(CENTER, CENTER);
        textFont(font, 14);
        text(label, x + w / 2, y + h / 2);
    }

    boolean isPressed() {
        return mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h;
    }
}
