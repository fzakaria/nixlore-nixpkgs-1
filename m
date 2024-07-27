From: "kylelovestoad" <kylelovestoad+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jetbrains.plugins: add makefile-language
Date: Sat, 27 Jul 2024 07:59:57 +0000
Message-ID: <330352.patch.e2b3504b4f99@nixpkgs.nixlore.dev>
In-Reply-To: <330352@nixpkgs.nixlore.dev>
References: <330352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330352/commits/e2b3504b4f99db819984741997a1ead0e54a2912
X-GitHub-Login: kylelovestoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 000786dc905f..c9011f77f31c 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -386,6 +386,37 @@
       },
       "name": "nixidea"
     },
+    "9333": {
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
+        "233.13135.1068": "https://plugins.jetbrains.com/files/9333/454471/makefile-233.13135.65.zip",
+        "241.17890.24": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.17890.43": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.45": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.50": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.61": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.62": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.63": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.69": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.76": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip",
+        "241.18034.82": "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip"
+      },
+      "name": "makefile-language"
+    },
     "9568": {
       "compatible": [
         "goland",
@@ -851,6 +882,8 @@
     "https://plugins.jetbrains.com/files/8182/466854/intellij-rust-233.15445.zip": "sha256-+Lc/avYBLpyIV63DlbhAJtieHDv4HdggqdGFDw9iqN0=",
     "https://plugins.jetbrains.com/files/8554/535094/featuresTrainer-241.17011.14.zip": "sha256-p26GW1NyVI8OR1VypeWUFWW8qlwB+LtzrEoKyXBwiCw=",
     "https://plugins.jetbrains.com/files/8607/555059/NixIDEA-0.4.0.14.zip": "sha256-oP/tvAqzMSDLJ0Jah1eLJDZIm9WhOZas7lPWrvjWFMM=",
+    "https://plugins.jetbrains.com/files/9333/454471/makefile-233.13135.65.zip": "sha256-DlPPG+7v/+kHE9mNyPyNAuZ0xsXIvExfCOID8C9hrgg=",
+    "https://plugins.jetbrains.com/files/9333/508273/makefile-241.14494.150.zip": "sha256-yvFC9OSluy+mdnSyENOcJaHNkbPKPkBiWVbB4YlDVSA=",
     "https://plugins.jetbrains.com/files/9568/534161/go-plugin-241.17011.2.zip": "sha256-6+VdZVI/U+UxxNZM1/Va8RsiHG0ZnR6PpoOAhaOqk9U="
   }
 }
