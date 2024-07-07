From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] populate maintainers/categories-set.nix
Date: Sun, 07 Jul 2024 21:30:25 +0000
Message-ID: <325357.patch.14c2171b4cc5@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/14c2171b4cc55ff1064a78b8924652eee0c75386
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a proof-of-concept for NixOS RFC 146

Double wip because it lacks the descriptions.
---
 lib/categories.nix | 859 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 859 insertions(+)

diff --git a/lib/categories.nix b/lib/categories.nix
index 7ae015f60886..3942ef5f5097 100644
--- a/lib/categories.nix
+++ b/lib/categories.nix
@@ -36,12 +36,871 @@
 
 let
   mainCategories = {
+    audioVideo = {
+      name = "audioVideo";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    audio = {
+      name = "audio";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    video = {
+      name = "video";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    development = {
+      name = "development";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    education = {
+      name = "education";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    game = {
+      name = "game";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    graphics = {
+      name = "graphics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    network = {
+      name = "network";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    office = {
+      name = "office";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    science = {
+      name = "science";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    settings = {
+      name = "settings";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    system = {
+      name = "system";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    utility = {
+      name = "utility";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
   };
 
   additionalCategories = {
+    _2DGraphics = {
+      name = "2DGraphics";
+      description = ''
+        2D based graphical application
+      '';
+      relatedCategories = [];
+    };
+    _3DGraphics = {
+      name = "3DGraphics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    accessibility = {
+      name = "accessibility";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    actionGame = {
+      name = "actionGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    adult = {
+      name = "adult";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    adventureGame = {
+      name = "adventureGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    amusement = {
+      name = "amusement";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    arcadeGame = {
+      name = "arcadeGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    archiving = {
+      name = "archiving";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    art = {
+      name = "art";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    artificialIntelligence = {
+      name = "artificialIntelligence";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    astronomy = {
+      name = "astronomy";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    audioVideoEditing = {
+      name = "audioVideoEditing";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    biology = {
+      name = "biology";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    blocksGame = {
+      name = "blocksGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    boardGame = {
+      name = "boardGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    building = {
+      name = "building";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    calculator = {
+      name = "calculator";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    calendar = {
+      name = "calendar";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    cardGame = {
+      name = "cardGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    chart = {
+      name = "chart";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    chat = {
+      name = "chat";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    chemistry = {
+      name = "chemistry";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    clock = {
+      name = "clock";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    compression = {
+      name = "compression";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    computerScience = {
+      name = "computerScience";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    consoleOnly = {
+      name = "consoleOnly";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    construction = {
+      name = "construction";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    contactManagement = {
+      name = "contactManagement";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    core = {
+      name = "core";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    dataVisualization = {
+      name = "dataVisualization";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    database = {
+      name = "database";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    debugger = {
+      name = "debugger";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    desktopSettings = {
+      name = "desktopSettings";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    dialup = {
+      name = "dialup";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    dictionary = {
+      name = "dictionary";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    discBurning = {
+      name = "discBurning";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    documentation = {
+      name = "documentation";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    economy = {
+      name = "economy";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    electricity = {
+      name = "electricity";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    electronics = {
+      name = "electronics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    email = {
+      name = "email";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    emulator = {
+      name = "emulator";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    engineering = {
+      name = "engineering";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    feed = {
+      name = "feed";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    fileManager = {
+      name = "fileManager";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    fileTools = {
+      name = "fileTools";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    fileTransfer = {
+      name = "fileTransfer";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    filesystem = {
+      name = "filesystem";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    finance = {
+      name = "finance";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    flowChart = {
+      name = "flowChart";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    geography = {
+      name = "geography";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    geology = {
+      name = "geology";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    geoscience = {
+      name = "geoscience";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    gnome = {
+      name = "gnome";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    gtk = {
+      name = "gtk";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    guiDesigner = {
+      name = "guiDesigner";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    hamRadio = {
+      name = "hamRadio";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    hardwareSettings = {
+      name = "hardwareSettings";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    history = {
+      name = "history";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    humanities = {
+      name = "humanities";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    ide = {
+      name = "ide";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    imageProcessing = {
+      name = "imageProcessing";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    instantMessaging = {
+      name = "instantMessaging";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    ircClient = {
+      name = "ircClient";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    java = {
+      name = "java";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    kde = {
+      name = "kde";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    kidsGame = {
+      name = "kidsGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    languages = {
+      name = "languages";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    literature = {
+      name = "literature";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    logicGame = {
+      name = "logicGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    maps = {
+      name = "maps";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    math = {
+      name = "math";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    medicalSoftware = {
+      name = "medicalSoftware";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    midi = {
+      name = "midi";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    mixer = {
+      name = "mixer";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    monitor = {
+      name = "monitor";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    motif = {
+      name = "motif";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    music = {
+      name = "music";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    news = {
+      name = "news";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    numericalAnalysis = {
+      name = "numericalAnalysis";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    ocr = {
+      name = "ocr";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    p2p = {
+      name = "p2p";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    packageManager = {
+      name = "packageManager";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    parallelComputing = {
+      name = "parallelComputing";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    pda = {
+      name = "pda";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    photography = {
+      name = "photography";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    physics = {
+      name = "physics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    player = {
+      name = "player";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    presentation = {
+      name = "presentation";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    printing = {
+      name = "printing";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    profiling = {
+      name = "profiling";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    projectManagement = {
+      name = "projectManagement";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    publishing = {
+      name = "publishing";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    qt = {
+      name = "qt";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    rasterGraphics = {
+      name = "rasterGraphics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    recorder = {
+      name = "recorder";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    remoteAccess = {
+      name = "remoteAccess";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    revisionControl = {
+      name = "revisionControl";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    robotics = {
+      name = "robotics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    rolePlaying = {
+      name = "rolePlaying";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    scanning = {
+      name = "scanning";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    security = {
+      name = "security";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    sequencer = {
+      name = "sequencer";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    shooter = {
+      name = "shooter";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    simulation = {
+      name = "simulation";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    spirituality = {
+      name = "spirituality";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    sports = {
+      name = "sports";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    sportsGame = {
+      name = "sportsGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    spreadsheet = {
+      name = "spreadsheet";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    strategyGame = {
+      name = "strategyGame";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    telephony = {
+      name = "telephony";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    telephonyTools = {
+      name = "telephonyTools";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    terminalEmulator = {
+      name = "terminalEmulator";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    textEditor = {
+      name = "textEditor";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    textTools = {
+      name = "textTools";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    translation = {
+      name = "translation";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    tuner = {
+      name = "tuner";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    tv = {
+      name = "tv";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    vectorGraphics = {
+      name = "vectorGraphics";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    videoConference = {
+      name = "videoConference";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    viewer = {
+      name = "viewer";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    webBrowser = {
+      name = "webBrowser";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    webDevelopment = {
+      name = "webDevelopment";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    wordProcessor = {
+      name = "wordProcessor";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    xfce = {
+      name = "xfce";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
   };
 
   reservedCategories = {
+    applet = {
+      name = "applet";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    screensaver = {
+      name = "screensaver";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    shell = {
+      name = "shell";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
+    trayIcon = {
+      name = "trayIcon";
+      description = ''
+      '';
+      relatedCategories = [];
+    };
   };
 
   # "Custom" list of categories for the use of Nixpkgs
