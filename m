From: "Daniel S. Lee" <dan@danslee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] jetbrains.plugins: update
Date: Sun, 05 Nov 2023 02:26:13 +0000
Message-ID: <265558.patch.8dfa8a9147fe@nixpkgs.nixlore.dev>
In-Reply-To: <265558@nixpkgs.nixlore.dev>
References: <265558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265558/commits/8dfa8a9147fe9833f6ea48ea42b57b176842ef76
X-GitHub-Login: dan-smetana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 213 ++++++++----------
 1 file changed, 100 insertions(+), 113 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 6475b3949157..3cc2691820dc 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -17,17 +17,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10072.32": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10072.781": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10203.29": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.10203.8": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "232.9921.42": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip"
+        "232.10072.32": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10072.781": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10203.29": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10203.8": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "232.9921.42": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip",
+        "233.10527.39": "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip"
       },
       "name": "ideavim"
     },
@@ -36,7 +35,7 @@
         "idea-ultimate"
       ],
       "builds": {
-        "232.10203.10": "https://plugins.jetbrains.com/files/631/424931/python-232.10203.10.zip"
+        "232.10227.8": "https://plugins.jetbrains.com/files/631/435330/python-232.10227.8.zip"
       },
       "name": "python"
     },
@@ -48,7 +47,7 @@
       ],
       "builds": {
         "232.10072.781": "https://plugins.jetbrains.com/files/6954/429805/kotlin-plugin-232-1.9.20-release-507-IJ10072.27.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/6954/429805/kotlin-plugin-232-1.9.20-release-507-IJ10072.27.zip"
+        "232.10227.8": "https://plugins.jetbrains.com/files/6954/429805/kotlin-plugin-232-1.9.20-release-507-IJ10072.27.zip"
       },
       "name": "kotlin"
     },
@@ -69,17 +68,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/6981/418297/ini-232.10072.32.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/6981/418297/ini-232.10072.32.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/6981/418297/ini-232.10072.32.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/6981/407868/ini-232.9921.89.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/6981/424370/ini-233.8264.32.zip"
+        "233.10527.39": "https://plugins.jetbrains.com/files/6981/433032/ini-233.10527.39.zip"
       },
       "name": "ini"
     },
@@ -90,7 +88,7 @@
       ],
       "builds": {
         "232.10072.32": "https://plugins.jetbrains.com/files/7219/419684/Symfony_Plugin-2022.1.259.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/7219/419684/Symfony_Plugin-2022.1.259.zip"
+        "232.10227.8": "https://plugins.jetbrains.com/files/7219/419684/Symfony_Plugin-2022.1.259.zip"
       },
       "name": "symfony-support"
     },
@@ -101,7 +99,7 @@
       ],
       "builds": {
         "232.10072.32": "https://plugins.jetbrains.com/files/7320/346181/PHP_Annotations-9.4.0.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/7320/346181/PHP_Annotations-9.4.0.zip"
+        "232.10227.8": "https://plugins.jetbrains.com/files/7320/346181/PHP_Annotations-9.4.0.zip"
       },
       "name": "php-annotations"
     },
@@ -114,11 +112,11 @@
         "rust-rover"
       ],
       "builds": {
-        "232.10203.10": "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/7322/405773/python-ce-233.8264.8.zip"
+        "232.10227.11": "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip",
+        "233.10527.39": "https://plugins.jetbrains.com/files/7322/423134/python-ce-233.10527.20.zip"
       },
       "name": "python-community-edition"
     },
@@ -138,15 +136,14 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip"
       },
       "name": "-deprecated-rust"
@@ -167,15 +164,14 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip"
       },
       "name": "-deprecated-rust-beta"
@@ -191,11 +187,10 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip"
+        "232.10227.11": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/8554/374977/featuresTrainer-232.9559.6.zip"
       },
       "name": "ide-features-trainer"
     },
@@ -216,17 +211,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip"
+        "233.10527.39": "https://plugins.jetbrains.com/files/8607/422943/NixIDEA-0.4.0.11.zip"
       },
       "name": "nixidea"
     },
@@ -235,7 +229,7 @@
         "idea-ultimate"
       ],
       "builds": {
-        "232.10203.10": "https://plugins.jetbrains.com/files/9568/424398/go-plugin-232.10203.2.zip"
+        "232.10227.8": "https://plugins.jetbrains.com/files/9568/424398/go-plugin-232.10203.2.zip"
       },
       "name": "go"
     },
@@ -256,17 +250,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10072.32": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10072.781": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10203.29": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.10203.8": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "232.9921.42": "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/10037/417702/CSVEditor-3.2.2-233.zip"
+        "232.10072.32": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10072.781": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10203.29": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10203.8": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "232.9921.42": "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip",
+        "233.10527.39": "https://plugins.jetbrains.com/files/10037/432492/CSVEditor-3.2.3-233.zip"
       },
       "name": "csv-editor"
     },
@@ -287,17 +280,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/12062/405118/keymap-vscode-233.8264.3.zip"
+        "233.10527.39": "https://plugins.jetbrains.com/files/12062/421207/keymap-vscode-233.10527.7.zip"
       },
       "name": "vscode-keymap"
     },
@@ -318,17 +310,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/12559/405631/keymap-eclipse-233.8264.9.zip"
+        "233.10527.39": "https://plugins.jetbrains.com/files/12559/421371/keymap-eclipse-233.10527.14.zip"
       },
       "name": "eclipse-keymap"
     },
@@ -349,17 +340,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/13017/405636/keymap-visualStudio-233.8264.9.zip"
+        "233.10527.39": "https://plugins.jetbrains.com/files/13017/421405/keymap-visualStudio-233.10527.14.zip"
       },
       "name": "visual-studio-keymap"
     },
@@ -380,17 +370,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "232.10072.32": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "232.10072.781": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "232.10203.10": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "232.10203.14": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "232.10203.15": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "232.10203.20": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "232.10203.29": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "232.10203.8": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "232.10227.11": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "232.10227.6": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "232.10227.8": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "232.10227.9": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "232.9921.42": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "233.8264.32": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
+        "233.10527.39": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
       },
       "name": "darcula-pitch-black"
     },
@@ -411,17 +400,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10072.32": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10072.781": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10203.29": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.10203.8": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "232.9921.42": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip"
+        "232.10072.32": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10072.781": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10203.29": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10203.8": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "232.9921.42": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip",
+        "233.10527.39": "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip"
       },
       "name": "github-copilot"
     },
@@ -442,17 +430,16 @@
         "webstorm"
       ],
       "builds": {
-        "232.10072.31": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "232.10072.32": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "232.10072.781": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "232.10203.10": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "232.10203.14": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "232.10203.15": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "232.10203.20": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "232.10203.29": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "232.10203.8": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "232.10227.11": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "232.10227.6": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "232.10227.8": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "232.10227.9": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "232.9921.42": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
+        "233.10527.39": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
       },
       "name": "netbeans-6-5-keymap"
     },
@@ -463,37 +450,37 @@
         "rust-rover"
       ],
       "builds": {
-        "232.10203.10": "https://plugins.jetbrains.com/files/22407/424393/intellij-rust-232.18264.32.zip",
-        "232.9921.42": "https://plugins.jetbrains.com/files/22407/424393/intellij-rust-232.18264.32.zip",
-        "233.8264.32": "https://plugins.jetbrains.com/files/22407/424371/intellij-rust-233.18264.32.zip"
+        "232.10227.8": "https://plugins.jetbrains.com/files/22407/433744/intellij-rust-232.20527.39.zip",
+        "232.9921.42": "https://plugins.jetbrains.com/files/22407/433744/intellij-rust-232.20527.39.zip",
+        "233.10527.39": "https://plugins.jetbrains.com/files/22407/433033/intellij-rust-233.20527.39.zip"
       },
       "name": "rust"
     }
   },
   "files": {
-    "https://plugins.jetbrains.com/files/10037/417699/CSVEditor-3.2.2-232.zip": "sha256-3bHSRhzvVO07mvuD6tpkiKFXTF66zCK/wpXFVb8IkfY=",
-    "https://plugins.jetbrains.com/files/10037/417702/CSVEditor-3.2.2-233.zip": "sha256-n4psF9fFFU8ohtbOndRx6i20EntjEzL3BvMObAZyOOw=",
+    "https://plugins.jetbrains.com/files/10037/432491/CSVEditor-3.2.3-232.zip": "sha256-H/LRD/5Q9qtYCq4CSonqQcJ4IcdefI/vg2Jlmc0vaJY=",
+    "https://plugins.jetbrains.com/files/10037/432492/CSVEditor-3.2.3-233.zip": "sha256-qbQ2ArW1NcER+LbiVqpB+Sdmi5s78u8jfNmEb+2Nmrg=",
     "https://plugins.jetbrains.com/files/12062/364117/keymap-vscode-232.8660.88.zip": "sha256-q5i1eAANK+6uBYrtioKLzvJf5ALUB0K4d31Ut0vT/lE=",
-    "https://plugins.jetbrains.com/files/12062/405118/keymap-vscode-233.8264.3.zip": "sha256-cB3DTeWhDgAwHlxwYogd0/DuYBzo5DqaRtBvEC/p8I4=",
+    "https://plugins.jetbrains.com/files/12062/421207/keymap-vscode-233.10527.7.zip": "sha256-ao0YYoDH5766u9L3Af4UnUNshugFWyATiq4sA02iFYs=",
     "https://plugins.jetbrains.com/files/12559/364124/keymap-eclipse-232.8660.88.zip": "sha256-eRCsivZbDNrc+kesa9jVsOoMFFz+WpYfSMXxPCCjWjw=",
-    "https://plugins.jetbrains.com/files/12559/405631/keymap-eclipse-233.8264.9.zip": "sha256-d54ipHXOwl3AZD5k72s1vTHzevRA4v+WfGUItGtUIn8=",
+    "https://plugins.jetbrains.com/files/12559/421371/keymap-eclipse-233.10527.14.zip": "sha256-hDBCh9RQ2fh7zhnpAspKsjmWPiUmTmNHkxAQvMzwmu8=",
     "https://plugins.jetbrains.com/files/13017/364038/keymap-visualStudio-232.8660.88.zip": "sha256-5S8u7w14fLkaTcjACfUSun9pMNtPk20/8+Dr5Sp9sDE=",
-    "https://plugins.jetbrains.com/files/13017/405636/keymap-visualStudio-233.8264.9.zip": "sha256-A3qx1stw9cTaD/dUmJ8q4j7yLnlvdq6yINZGuA9zDBQ=",
+    "https://plugins.jetbrains.com/files/13017/421405/keymap-visualStudio-233.10527.14.zip": "sha256-hmYWPmdH5SvGxhTwzqrzLAx6lhLWCy5AlT5vWyJolRc=",
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
-    "https://plugins.jetbrains.com/files/164/428541/IdeaVim-2.6.3.zip": "sha256-Vjw6DhQqGc6uwRS2UGRGOUkrpKLuKXg7PfyKjoWr+Ss=",
-    "https://plugins.jetbrains.com/files/17718/424435/github-copilot-intellij-1.3.3.3572.zip": "sha256-ZGaUbIDcMThJRFW1ei6oiMxS8StvURJNXuFMA4LFt4E=",
+    "https://plugins.jetbrains.com/files/164/437939/IdeaVim-2.7.1-signed.zip": "sha256-Ksuin7pyzZUtxD4cNeS7Au5mRJLaj6kJEiGRdKJ0LS8=",
+    "https://plugins.jetbrains.com/files/17718/434640/github-copilot-intellij-1.4.0.3748.zip": "sha256-riDROUTCuZOxBCtZVYmAtBZLM+kl/H64D2eEHzAfQ3A=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
-    "https://plugins.jetbrains.com/files/22407/424371/intellij-rust-233.18264.32.zip": "sha256-WJnaLx1fbpKZ6HEKWgWIUBEbYZZMLzQfpknTYIrEWYo=",
-    "https://plugins.jetbrains.com/files/22407/424393/intellij-rust-232.18264.32.zip": "sha256-OCZWR5+zP9oV9f103m2RgRzle9wHGvtGw9TZ67i6l3w=",
-    "https://plugins.jetbrains.com/files/631/424931/python-232.10203.10.zip": "sha256-E2s7/gXstQTLBcogiBitrfSBRSstNn9/BUJLHTMXlkA=",
+    "https://plugins.jetbrains.com/files/22407/433033/intellij-rust-233.20527.39.zip": "sha256-+d4WjM7s2Ciyl2ONiA0A0KK7Mk5oK7vWkJIM78ibQW0=",
+    "https://plugins.jetbrains.com/files/22407/433744/intellij-rust-232.20527.39.zip": "sha256-J63q7r5jtkupzBkW2IQMc56p+cIYu79NSTFeXIbEA5k=",
+    "https://plugins.jetbrains.com/files/631/435330/python-232.10227.8.zip": "sha256-mcgHYa6b8QdHhK2wn3OR/lvgVb/o6zJj77pBjKQsOOk=",
     "https://plugins.jetbrains.com/files/6954/429805/kotlin-plugin-232-1.9.20-release-507-IJ10072.27.zip": "sha256-JZinKjBnbDR9BR85yHlf1LQ36D6skiGId9JZU9VyQAw=",
     "https://plugins.jetbrains.com/files/6981/407868/ini-232.9921.89.zip": "sha256-XIdhTQMxl/nJnntfQlHLlcyA79IS3hnGEGrXhKBFgY0=",
     "https://plugins.jetbrains.com/files/6981/418297/ini-232.10072.32.zip": "sha256-eC5Zs6ph/4C3Xf6e07DfyqhBmsG3bAFLnvae1JiFzpE=",
-    "https://plugins.jetbrains.com/files/6981/424370/ini-233.8264.32.zip": "sha256-Ey15G3vM6v1J7go+DSIXpgLLbLf2hQYAhnwsOUTDMSA=",
     "https://plugins.jetbrains.com/files/6981/424401/ini-232.10203.2.zip": "sha256-r74BH8XsbT/XHb5pyIVNqQFGVHYdT+qun2R1EyX7uyc=",
+    "https://plugins.jetbrains.com/files/6981/433032/ini-233.10527.39.zip": "sha256-R+jrykFkx96cbwqYzTteV0WPJW3pFFRLCSO5qX41hRo=",
     "https://plugins.jetbrains.com/files/7219/419684/Symfony_Plugin-2022.1.259.zip": "sha256-3UxSPvEXXhAf3zYg2H/jja4F5fuDFWQ6SWFRvcWJ0Iw=",
     "https://plugins.jetbrains.com/files/7320/346181/PHP_Annotations-9.4.0.zip": "sha256-hT5K4w4lhvNwDzDMDSvsIDGj9lyaRqglfOhlbNdqpWs=",
-    "https://plugins.jetbrains.com/files/7322/405773/python-ce-233.8264.8.zip": "sha256-LjN0BkcnX8mVHh2dPULddVwooi9fcABkrRVhTPA7XSo=",
+    "https://plugins.jetbrains.com/files/7322/423134/python-ce-233.10527.20.zip": "sha256-Ik9bVJxAxgU8rFZDqIU6j+9FglPsewcvGQljYeVZsIY=",
     "https://plugins.jetbrains.com/files/7322/424425/python-ce-232.10203.2.zip": "sha256-ZEWKmCsb3mpiW1pflQQ7+f0867av/YGqJQpnT1etjCE=",
     "https://plugins.jetbrains.com/files/8182/372556/intellij-rust-0.4.200.5420-232-beta.zip": "sha256-ZlSfPvhPixEz5JxU9qyG0nL3jiSjr4gKaf/xYcQI1vQ=",
     "https://plugins.jetbrains.com/files/8182/395553/intellij-rust-0.4.201.5424-232.zip": "sha256-pVwBEyUCx/DJET9uIm8vxFeChE8FskWyfLjDpfg2mAE=",
