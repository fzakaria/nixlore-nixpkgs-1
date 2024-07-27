From: "kylelovestoad" <kylelovestoad+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] jetbrains.plugins: add -ignore
Date: Sat, 27 Jul 2024 07:59:56 +0000
Message-ID: <330352.patch.d0024d10165e@nixpkgs.nixlore.dev>
In-Reply-To: <330352@nixpkgs.nixlore.dev>
References: <330352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330352/commits/d0024d10165e01cbb2a8409e53077795cfc5bd24
X-GitHub-Login: kylelovestoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index b348bffeb257..000786dc905f 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -249,6 +249,37 @@
       },
       "name": "asciidoc"
     },
+    "7495": {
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
+        "233.13135.1068": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.17890.24": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.17890.43": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.45": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.50": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.61": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.62": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.63": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.69": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.76": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip",
+        "241.18034.82": "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip"
+      },
+      "name": "-ignore"
+    },
     "8182": {
       "compatible": [
         "clion",
@@ -816,6 +847,7 @@
     "https://plugins.jetbrains.com/files/7322/559299/python-ce-241.18034.55.zip": "sha256-e+MewymlNWzbut8eADe8jwqco921ULe83eLEGpDf1GY=",
     "https://plugins.jetbrains.com/files/7391/531687/asciidoctor-intellij-plugin-0.41.14.zip": "sha256-icVvR79Ut6RopPKqvUQf4ZHKg14LV8/KWUZfQh/BYV8=",
     "https://plugins.jetbrains.com/files/7391/561441/asciidoctor-intellij-plugin-0.42.2.zip": "sha256-oKczkLHAk2bJRNRgToVe0ySEJGF8+P4oWqQ33olwzWw=",
+    "https://plugins.jetbrains.com/files/7495/518247/ignore-4.5.3.zip": "sha256-+dL7gTnjszdPVjEG0HICZHAEPz4+iK2Wt4VLx6BZqoM=",
     "https://plugins.jetbrains.com/files/8182/466854/intellij-rust-233.15445.zip": "sha256-+Lc/avYBLpyIV63DlbhAJtieHDv4HdggqdGFDw9iqN0=",
     "https://plugins.jetbrains.com/files/8554/535094/featuresTrainer-241.17011.14.zip": "sha256-p26GW1NyVI8OR1VypeWUFWW8qlwB+LtzrEoKyXBwiCw=",
     "https://plugins.jetbrains.com/files/8607/555059/NixIDEA-0.4.0.14.zip": "sha256-oP/tvAqzMSDLJ0Jah1eLJDZIm9WhOZas7lPWrvjWFMM=",
