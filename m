From: "kylelovestoad" <kylelovestoad+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jetbrains.plugins: add rainbow-brackets
Date: Sat, 27 Jul 2024 07:59:55 +0000
Message-ID: <330352.patch.a500df97cf97@nixpkgs.nixlore.dev>
In-Reply-To: <330352@nixpkgs.nixlore.dev>
References: <330352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330352/commits/a500df97cf975d1d8228b22b86c8b48690955b5a
X-GitHub-Login: kylelovestoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index d789b035084c..b348bffeb257 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -397,6 +397,37 @@
       },
       "name": "csv-editor"
     },
+    "10080": {
+      "compatible": [
+        "clion",
+        "datagrip",
+        "goland",
+        "idea-community",
+        "idea-ultimate",
+        "mps",
+        "phpstorm",
+        "pycharm-community",
+        "pycharm-professional",
+        "rider",
+        "ruby-mine",
+        "rust-rover",
+        "webstorm"
+      ],
+      "builds": {
+        "233.13135.1068": "https://plugins.jetbrains.com/files/10080/579100/intellij-rainbow-brackets-2024.2.6-233.zip",
+        "241.17890.24": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.17890.43": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.45": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.50": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.61": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.62": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.63": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.69": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.76": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip",
+        "241.18034.82": "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip"
+      },
+      "name": "rainbow-brackets"
+    },
     "11349": {
       "compatible": [
         "clion",
@@ -755,6 +786,8 @@
   "files": {
     "https://plugins.jetbrains.com/files/10037/493010/CSVEditor-3.3.0-241.zip": "sha256-P8AFMVp/rFi7zTh9f/i45q/QalvI37itnK57Dz/W/z4=",
     "https://plugins.jetbrains.com/files/10037/493012/CSVEditor-3.3.0-233.zip": "sha256-C3l3Z9a7maCrMjc2Fk/wf3AoExRbvN+fn2mAtXigt0A=",
+    "https://plugins.jetbrains.com/files/10080/579100/intellij-rainbow-brackets-2024.2.6-233.zip": "sha256-4ogV2TxNdMS2Vv7klHliTib5cQuPhgSZb7+LOGd7+SI=",
+    "https://plugins.jetbrains.com/files/10080/579101/intellij-rainbow-brackets-2024.2.6-241.zip": "sha256-E3kDcJm627fvYyLC5TnxMxke+vleUT9oWIO0y21/+Pk=",
     "https://plugins.jetbrains.com/files/11349/578646/aws-toolkit-jetbrains-standalone-3.20-233.zip": "sha256-Xa+swM/llXNDTg5ol5Li25VPKZuZQYpboCnaxIQuVLI=",
     "https://plugins.jetbrains.com/files/11349/578649/aws-toolkit-jetbrains-standalone-3.20-241.zip": "sha256-M4xEhew2p2fPrEuVgnrkfuWs8HYQwi89dSda5o0f9/s=",
     "https://plugins.jetbrains.com/files/12062/508223/keymap-vscode-241.14494.150.zip": "sha256-LeQ5vi9PCJYmWNmT/sutWjSlwZaAYYuEljVJBYG2VpY=",
