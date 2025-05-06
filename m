From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.plugins: update
Date: Tue, 06 May 2025 08:51:19 +0000
Message-ID: <404587.patch.f346aea91c62@nixpkgs.nixlore.dev>
In-Reply-To: <404587@nixpkgs.nixlore.dev>
References: <404587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404587/commits/f346aea91c6277753804da8826f4bd51a58b22a8
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 327 +++++++++---------
 1 file changed, 164 insertions(+), 163 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index d027877ecb97..8f33d6cb5b01 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -17,17 +17,17 @@
       ],
       "builds": {
         "243.22562.218": "https://plugins.jetbrains.com/files/164/676777/IdeaVIM-2.19.0.zip",
-        "243.24978.603": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip"
+        "243.24978.603": "https://plugins.jetbrains.com/files/164/718030/IdeaVIM-2.22.0.zip",
+        "251.23774.424": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip"
       },
       "name": "ideavim"
     },
@@ -36,7 +36,7 @@
         "idea-ultimate"
       ],
       "builds": {
-        "251.23774.435": "https://plugins.jetbrains.com/files/631/717448/python-251.23774.456.zip"
+        "251.23774.435": "https://plugins.jetbrains.com/files/631/718719/python-251.23774.460.zip"
       },
       "name": "python"
     },
@@ -160,18 +160,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/6981/654905/ini-243.22562.236.zip",
+        "243.22562.218": null,
         "243.24978.603": "https://plugins.jetbrains.com/files/6981/680778/ini-243.24978.60.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip"
+        "251.23774.424": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip"
       },
       "name": "ini"
     },
@@ -193,16 +193,16 @@
       "builds": {
         "243.22562.218": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
         "243.24978.603": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip"
+        "251.23774.424": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip"
       },
       "name": "acejump"
     },
@@ -274,10 +274,10 @@
         "phpstorm"
       ],
       "builds": {
-        "251.23774.435": "https://plugins.jetbrains.com/files/7219/605730/Symfony_Plugin-2024.1.276.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/7219/605730/Symfony_Plugin-2024.1.276.zip"
+        "251.23774.435": "https://plugins.jetbrains.com/files/7219/723615/Symfony_Plugin-2025.1.278.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/7219/723615/Symfony_Plugin-2025.1.278.zip"
       },
-      "name": "symfony-support"
+      "name": "symfony-plugin"
     },
     "7320": {
       "compatible": [
@@ -285,8 +285,8 @@
         "phpstorm"
       ],
       "builds": {
-        "251.23774.435": null,
-        "251.23774.436": null
+        "251.23774.435": "https://plugins.jetbrains.com/files/7320/718466/PHP_Annotations-12.0.0.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/7320/718466/PHP_Annotations-12.0.0.zip"
       },
       "name": "php-annotations"
     },
@@ -303,15 +303,15 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/7322/646590/python-ce-243.22562.145.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip"
+        "243.22562.218": null,
+        "251.23774.424": "https://plugins.jetbrains.com/files/7322/704420/python-ce-251.23774.200.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip"
       },
       "name": "python-community-edition"
     },
@@ -333,16 +333,16 @@
       "builds": {
         "243.22562.218": "https://plugins.jetbrains.com/files/7391/658997/asciidoctor-intellij-plugin-0.43.6.zip",
         "243.24978.603": "https://plugins.jetbrains.com/files/7391/658997/asciidoctor-intellij-plugin-0.43.6.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip"
+        "251.23774.424": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip"
       },
       "name": "asciidoc"
     },
@@ -393,18 +393,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "243.24978.603": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip"
+        "243.22562.218": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "243.24978.603": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.424": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip"
       },
       "name": "gittoolbox"
     },
@@ -425,17 +425,17 @@
       ],
       "builds": {
         "243.22562.218": null,
-        "243.24978.603": "https://plugins.jetbrains.com/files/7724/680796/clouds-docker-impl-243.24978.54.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip"
+        "243.24978.603": null,
+        "251.23774.424": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip"
       },
       "name": "docker"
     },
@@ -566,7 +566,7 @@
       ],
       "builds": {
         "243.22562.218": "https://plugins.jetbrains.com/files/8327/615097/Minecraft_Development-2024.3-1.8.2.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/8327/704864/Minecraft_Development-2025.1-1.8.3.zip"
+        "251.23774.435": "https://plugins.jetbrains.com/files/8327/718480/Minecraft_Development-2025.1-1.8.4.zip"
       },
       "name": "minecraft-development"
     },
@@ -938,18 +938,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/11349/714101/aws-toolkit-jetbrains-standalone-3.66-243.zip",
-        "243.24978.603": "https://plugins.jetbrains.com/files/11349/714101/aws-toolkit-jetbrains-standalone-3.66-243.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip"
+        "243.22562.218": "https://plugins.jetbrains.com/files/11349/727964/aws-toolkit-jetbrains-standalone-3.69-243.zip",
+        "243.24978.603": "https://plugins.jetbrains.com/files/11349/727964/aws-toolkit-jetbrains-standalone-3.69-243.zip",
+        "251.23774.424": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip"
       },
       "name": "aws-toolkit"
     },
@@ -1288,18 +1288,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "243.24978.603": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip"
+        "243.22562.218": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "243.24978.603": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.424": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip"
       },
       "name": "github-copilot"
     },
@@ -1412,18 +1412,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "243.24978.603": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.424": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.426": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.429": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.430": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.435": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.436": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.437": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.442": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.444": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar",
-        "251.23774.445": "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar"
+        "243.22562.218": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "243.24978.603": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.424": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.426": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.429": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.430": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.435": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.436": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.437": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.442": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.444": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar",
+        "251.23774.445": "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar"
       },
       "name": "gerry-themes"
     },
@@ -1567,18 +1567,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "243.24978.603": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip"
+        "243.22562.218": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "243.24978.603": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.424": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip"
       },
       "name": "developer-tools"
     },
@@ -1612,9 +1612,9 @@
         "rust-rover"
       ],
       "builds": {
-        "251.23774.435": "https://plugins.jetbrains.com/files/22407/716547/intellij-rust-251.23774.445.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/22407/716547/intellij-rust-251.23774.445.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/22407/716547/intellij-rust-251.23774.445.zip"
+        "251.23774.435": "https://plugins.jetbrains.com/files/22407/722817/intellij-rust-251.23774.463.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/22407/722817/intellij-rust-251.23774.463.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/22407/722817/intellij-rust-251.23774.463.zip"
       },
       "name": "rust"
     },
@@ -1634,18 +1634,18 @@
         "webstorm"
       ],
       "builds": {
-        "243.22562.218": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "243.24978.603": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.424": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.426": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.429": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.430": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.435": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.436": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.437": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.442": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.444": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip",
-        "251.23774.445": "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip"
+        "243.22562.218": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "243.24978.603": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.424": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.426": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.429": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.430": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.435": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.436": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.437": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.442": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.444": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip",
+        "251.23774.445": "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip"
       },
       "name": "continue"
     },
@@ -1897,8 +1897,8 @@
     "https://plugins.jetbrains.com/files/10481/583591/intellij-hocon-2024.2.0.zip": "sha256-Bnnvy+HDNkx2DQM7N+JUa8hQzIA3H/5Y0WpWAjPmhUI=",
     "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip": "sha256-GO0bXJsHx9O1A6M9NUCv9m4JwKHs5plwSssgx+InNqE=",
     "https://plugins.jetbrains.com/files/11058/715249/Extra_Icons-2025.1.4.zip": "sha256-RhbHeugDhkdHy7XHPVUBjcQLB/kGIsN6BzalxvEr9Bs=",
-    "https://plugins.jetbrains.com/files/11349/714099/aws-toolkit-jetbrains-standalone-3.66-251.zip": "sha256-wJ4fJXvknP2gPF6/wAipSY3i46rc07NJvUH69ZR/0mI=",
-    "https://plugins.jetbrains.com/files/11349/714101/aws-toolkit-jetbrains-standalone-3.66-243.zip": "sha256-gkdKYyCmjdP1YJlkfE5bJZ9uj1xe66PuqpNpFd/G1dU=",
+    "https://plugins.jetbrains.com/files/11349/727964/aws-toolkit-jetbrains-standalone-3.69-243.zip": "sha256-lhB+uXwHw0hQrLCbnjVSjyiYzc68VhNPCOV2v8LImKE=",
+    "https://plugins.jetbrains.com/files/11349/727968/aws-toolkit-jetbrains-standalone-3.69-251.zip": "sha256-WmKiNSShDlAQprPOUdcO+6wabDsL6P43WefjVGF0bO0=",
     "https://plugins.jetbrains.com/files/12024/667413/ReSharperPlugin.CognitiveComplexity-2025.1.0-eap01.zip": "sha256-SWIXjxnwAf9dju1oOgzePrTY0lPNNX54Afp5OIkGGi4=",
     "https://plugins.jetbrains.com/files/12062/630060/keymap-vscode-243.21565.122.zip": "sha256-phv8MTGKNGzRviKzX+nIVTbkX4WkU82QVO5zXUQLtAo=",
     "https://plugins.jetbrains.com/files/12062/711097/keymap-vscode-251.23774.318.zip": "sha256-obbLL8n6gK8oFw8NnJbdAylPHfTv4GheBDnVFOUpwL0=",
@@ -1916,23 +1916,24 @@
     "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar": "sha256-mB09zvUg1hLXl9lgW1NEU+DyVel1utZv6s+mFykckYY=",
     "https://plugins.jetbrains.com/files/15976/593529/IDEA_Which-Key-0.10.3.jar": "sha256-2FlEaHf2rO6xgG3LnZIPt/XKgRGjpLSiEXCncfAf3bI=",
     "https://plugins.jetbrains.com/files/164/676777/IdeaVIM-2.19.0.zip": "sha256-yKpWQZGxfsKwPVTJLHpF4KGJ5ANCd73uxHlfdFE4Qf4=",
-    "https://plugins.jetbrains.com/files/164/710801/IdeaVIM-2.21.0.zip": "sha256-x+blg81BXwCXk7cwrXmofJs9syJLo58xGwSFFmqpLHE=",
+    "https://plugins.jetbrains.com/files/164/718030/IdeaVIM-2.22.0.zip": "sha256-ljENJsuANHhC3INUyUja0osSVQoBKOsjOiwbdUp/vxk=",
+    "https://plugins.jetbrains.com/files/164/728707/IdeaVIM-2.23.0.zip": "sha256-fFjwZZ++12XxQjSY7V2jMqfK6zQKRGxGJZksI2zBYhY=",
     "https://plugins.jetbrains.com/files/16604/715248/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.6.zip": "sha256-S7RPgVZjtSCUsdOJCgo1tm3ooyOfGmLEcvwrdBZEfOM=",
-    "https://plugins.jetbrains.com/files/17718/704003/github-copilot-intellij-1.5.40-243.zip": "sha256-eljjLNkW1zDx59zxIbbTbi1b+dZxkO1nlFuuOQ8a7YU=",
+    "https://plugins.jetbrains.com/files/17718/726456/github-copilot-intellij-1.5.43-243.zip": "sha256-l2xEpm8CcPKZ929Gr3NgU8T4dUwxbPyO+dv8zN6dWX4=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
     "https://plugins.jetbrains.com/files/18682/680233/Catppuccin_Theme-3.4.1.zip": "sha256-QOF3nAXOfYhNl3YUK1fc9z5H2uXTPm2X+6fVZ5QP8ZQ=",
     "https://plugins.jetbrains.com/files/18824/694222/CodeGlancePro-1.9.7-signed.zip": "sha256-8RjKjmadd1o/M+WTLtKPn354bbKgEht4nvWnMcRPN9w=",
-    "https://plugins.jetbrains.com/files/18922/716266/GerryThemes.jar": "sha256-UEqOBSjxz+ovQ+AqZg23QN8LypTc6yUV8/1xT93vjgI=",
+    "https://plugins.jetbrains.com/files/18922/734995/GerryThemes.jar": "sha256-bNZQnoCUpAyPzSRNeT1w8WOhILncjxh3ul6nOpglkK4=",
     "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip": "sha256-hoFfIid7lClHDiT+ZH3H+tFSvWYb1tSRZH1iif+kWrM=",
     "https://plugins.jetbrains.com/files/20146/633971/Mermaid-0.0.24_IJ.243.zip": "sha256-jGWRU0g120qYvvFiUFI10zvprTsemuIq3XmIjYxZGts=",
     "https://plugins.jetbrains.com/files/20146/717659/Mermaid-0.0.25_IJ.243.zip": "sha256-QqEjnN6lUUtHkDRFWPeV3vqgGB/ZfWGVDqtk8gwJEqY=",
     "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip": "sha256-N66Bh0AwHmg5N9PNguRAGtpJ/dLMWMp3rxjTgz9poFo=",
     "https://plugins.jetbrains.com/files/2162/640476/StringManipulation-9.15.0.zip": "sha256-TZPup3EJ0cBv4i2eVAQwVmmzy0rmt4KptEsk3C7baEM=",
     "https://plugins.jetbrains.com/files/21667/693656/code-complexity-plugin-1.6.2.zip": "sha256-2qDeC2Fxp4/IfiLPL1JDquJDCzONCp4m92Ht2fnCn/M=",
-    "https://plugins.jetbrains.com/files/21904/665427/intellij-developer-tools-plugin-6.3.0-signed.zip": "sha256-TEx5wg3Sf3rkhl6oj0hRrMdBJW9KMjZ/yNDgNYaeP28=",
+    "https://plugins.jetbrains.com/files/21904/726853/intellij-developer-tools-plugin-7.0.0-signed.zip": "sha256-8ZxPJoqlCGLaVBJjBp0OLJWeU+WL+B+QKECYB+VueSQ=",
     "https://plugins.jetbrains.com/files/21962/712840/clouds-docker-gateway-251.23774.311.zip": "sha256-bJo6iT4VO+XuTJQrcaf8H8ITELvgOWEy90PLuf2HoC8=",
-    "https://plugins.jetbrains.com/files/22407/716547/intellij-rust-251.23774.445.zip": "sha256-NlkO94GO5epSkkUfAYZUBwUjw9cZg6flajTRAyPv/GU=",
-    "https://plugins.jetbrains.com/files/22707/704500/continue-intellij-extension-1.0.8.zip": "sha256-jkVAWhxcwf6iWX6/dSK+z7cUR4PvqTdNxASYgaesYg0=",
+    "https://plugins.jetbrains.com/files/22407/722817/intellij-rust-251.23774.463.zip": "sha256-fnnUx5b3zcS8nYLP2ZLN5M2T2/+0anngNGMsgsznggA=",
+    "https://plugins.jetbrains.com/files/22707/728907/continue-intellij-extension-1.0.15.zip": "sha256-vNKBnaTcTYrPKPcYU0zWPc2cDgmX2N8lOhMqsiEW4yk=",
     "https://plugins.jetbrains.com/files/22857/640903/vcs-gitlab-243.22562.53.zip": "sha256-lDStIaRy9ZtCXZxM2RRrz/5oZeL90aRVS63wC4XkJNw=",
     "https://plugins.jetbrains.com/files/22857/654839/vcs-gitlab-243.23654.19.zip": "sha256-VKGZLlL8ALjr6JEQtjhXiIxNrnTPXIoXMToJkJux2dw=",
     "https://plugins.jetbrains.com/files/22857/716106/vcs-gitlab-IU-251.23774.435-IU.zip": "sha256-zNNFPPPnYLkSzXX3CA1IMA0cjeXMcPY58+v80/KjVkg=",
@@ -1942,26 +1943,26 @@
     "https://plugins.jetbrains.com/files/23927/715251/Extra_IDE_Tweaks-2025.1.4.zip": "sha256-L4hr5mAsl9CWCuRLjQfb2sNiXZcZN2ogZlw4/sB0CnU=",
     "https://plugins.jetbrains.com/files/24559/715250/Extra_Tools_Pack-2025.1.5.zip": "sha256-d+86LuTPJ3dPkXJzRZPdULolUyyqGQ2RsMAPQcfWnSI=",
     "https://plugins.jetbrains.com/files/26084/680234/markdtask-2025.1.1.zip": "sha256-NFHB5zWH8pUwz6OT8F7eIiapeEvHX24fj0Eo1qH45Aw=",
-    "https://plugins.jetbrains.com/files/631/717448/python-251.23774.456.zip": "sha256-wGFO5S8r/JY0hGGh8q4gDo1NBzAzPQNbKurU31UpHbg=",
+    "https://plugins.jetbrains.com/files/631/718719/python-251.23774.460.zip": "sha256-xXiqCHbnMU/h+88yLi5VmkdNjJWXUh1TCOGh4a1xq4I=",
     "https://plugins.jetbrains.com/files/6884/630038/handlebars-243.21565.122.zip": "sha256-pFKAZ8xFNfUh7/Hi4NYPDQAhRRYm4WKTpCQELqBfb40=",
     "https://plugins.jetbrains.com/files/6884/711128/handlebars-251.23774.318.zip": "sha256-34s7pOsqMaGoVYhCuAZtylNwplQOtNQJUppepsl4F4Q=",
-    "https://plugins.jetbrains.com/files/6981/654905/ini-243.22562.236.zip": "sha256-kL/A2R8j2JKMU61T/xJahPwKPYmwFCFy55NPSoBh/Xc=",
     "https://plugins.jetbrains.com/files/6981/680778/ini-243.24978.60.zip": "sha256-m2iKdm4f1h+k1XdQvJCd8T83jEKip+H1E1p8XMfrGcg=",
-    "https://plugins.jetbrains.com/files/6981/711004/ini-251.23774.318.zip": "sha256-mEkXewGfOr7foQl8tGJeiEeNL0aX+UCv+zRPdauQXwc=",
+    "https://plugins.jetbrains.com/files/6981/724264/ini-251.23774.466.zip": "sha256-CnoNNfcsbP9IipuqsBV1OZu+l3h7Yrs6MSofriDvI34=",
     "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip": "sha256-kVUEgfEKUupV/qlB4Dpzi5pFHjhVvX74XIPetKtjysM=",
+    "https://plugins.jetbrains.com/files/7086/724678/AceJump.zip": "sha256-b+ks6aev+Rb6kcIhTvMUBqVYU3/ZNtqrjjsasJ88LMg=",
     "https://plugins.jetbrains.com/files/7125/627704/GrepConsole-13.2.0-IJ2023.3.zip": "sha256-KY5VRiLJJwa9OVVog1W3MboZjwVboYwYm+i4eqooo44=",
     "https://plugins.jetbrains.com/files/7177/636663/fileWatcher-243.22562.13.zip": "sha256-8IHS3kmmbL8uQYnaMW7NgBIpBKT+XDJ4QDiiPZa5pzo=",
     "https://plugins.jetbrains.com/files/7177/654841/fileWatcher-243.23654.19.zip": "sha256-mlCow96mI2k7c/oGe064DqjUViOFhNgwNjF6DVyak4E=",
     "https://plugins.jetbrains.com/files/7177/711086/fileWatcher-251.23774.318.zip": "sha256-jNHP/vaCaolmvNUQRGmIgSR1ykjDtKqyJ69UIn5cz70=",
-    "https://plugins.jetbrains.com/files/7219/605730/Symfony_Plugin-2024.1.276.zip": "sha256-drNmhJMe+kuY2fcHjY+SQmkACvFk0rVI4vAhyZ/bgLc=",
-    "https://plugins.jetbrains.com/files/7322/646590/python-ce-243.22562.145.zip": "sha256-45UtQRZMtKF6addrrB3A+goeyICMfcZ2FKcJvJSqgg4=",
-    "https://plugins.jetbrains.com/files/7322/717454/python-ce-251.23774.456.zip": "sha256-9Fyt9xVaqFyuvZ3ox/udrUk9d8NnvC1a1IPinC5dL3U=",
+    "https://plugins.jetbrains.com/files/7219/723615/Symfony_Plugin-2025.1.278.zip": "sha256-Mzj9AA721bO5GKYrpAvDhzBoOgrxS1KFfnG1vySCUJQ=",
+    "https://plugins.jetbrains.com/files/7320/718466/PHP_Annotations-12.0.0.zip": "sha256-HfTd3zT/7sOrYutEkEzpFAu6AijrFrpHJg1ftP3N87Y=",
+    "https://plugins.jetbrains.com/files/7322/704420/python-ce-251.23774.200.zip": "sha256-ZEjp0bb5vGTGdpfeHAAEQ06D1+3z7XiojbvwHqNHHEg=",
+    "https://plugins.jetbrains.com/files/7322/718705/python-ce-251.23774.460.zip": "sha256-a66MzIxXJPmZhJlUvx4C5lqkzwlooFy5Izy2PKi303U=",
     "https://plugins.jetbrains.com/files/7391/658997/asciidoctor-intellij-plugin-0.43.6.zip": "sha256-3RJ7YVFtynyqeLIzdrirCMbWNZmUkJ+DT/9my71H0Dk=",
-    "https://plugins.jetbrains.com/files/7391/698673/asciidoctor-intellij-plugin-0.44.3.zip": "sha256-/LsS9rrvdt0URhpBuHJ/VQ/Ls7i7imv07F5PLEG9jZg=",
+    "https://plugins.jetbrains.com/files/7391/722116/asciidoctor-intellij-plugin-0.44.5.zip": "sha256-OqjgUctKp9bxVX3zXR48NGGUgZxmwBK6Olcsz0ZWEZ8=",
     "https://plugins.jetbrains.com/files/7425/603907/WakaTime.jar": "sha256-Z7ZWDomXnTdHFKOElMkt53imef6aT7H5XeD6lOOFxfQ=",
-    "https://plugins.jetbrains.com/files/7499/711707/gittoolbox-600.1.1_243-signed.zip": "sha256-ckG64ci/h0UlaFsTE63DzCAXWqNyLnqTfP5CcdutZM4=",
-    "https://plugins.jetbrains.com/files/7724/680796/clouds-docker-impl-243.24978.54.zip": "sha256-pGAUljrRizCer076iM1oKrNj54tN3VxSvYldfKAsqRE=",
-    "https://plugins.jetbrains.com/files/7724/715275/clouds-docker-impl-251.23774.426.zip": "sha256-hjnAx3bp6tVenCdpYm5Xr0QmyzFEWLUzDCdPyL6bB6k=",
+    "https://plugins.jetbrains.com/files/7499/721170/gittoolbox-600.1.2_243-signed.zip": "sha256-cnVK5tsExjEAqP3cuh1PgNjrZYt2dVGQ/RL/jr89Zew=",
+    "https://plugins.jetbrains.com/files/7724/724240/clouds-docker-impl-251.23774.466.zip": "sha256-2o1CaX3Xe86ZksIMW9ZqvnuvfvnqSddDDxEU/SFWER8=",
     "https://plugins.jetbrains.com/files/8097/636616/graphql-243.22562.13.zip": "sha256-rr2pO0mIsqWXYZgwEhcQJlk0lQabxnIPxqRCGdTFaTw=",
     "https://plugins.jetbrains.com/files/8097/680200/graphql-243.24978.46.zip": "sha256-RJELd6KPzlRu+UwWBPW1fN33Zj0PcgQ0hGCJ6+ii/fI=",
     "https://plugins.jetbrains.com/files/8097/711188/graphql-251.23774.318.zip": "sha256-O+gSW36MwqQqUiZBQl8J4NFNK+jFowtT9k1ykhSraxM=",
@@ -1969,7 +1970,7 @@
     "https://plugins.jetbrains.com/files/8195/672659/toml-243.23654.183.zip": "sha256-OFoWuz5z0BcZJqWkS+vkcD/Q0e5IUnQRY84/GEQQIb8=",
     "https://plugins.jetbrains.com/files/8195/715934/toml-251.23774.429.zip": "sha256-cNWs+ycKlqednnqJAm4AkqF3LTdMt8jhwWWiEDdKQE4=",
     "https://plugins.jetbrains.com/files/8327/615097/Minecraft_Development-2024.3-1.8.2.zip": "sha256-4c1nxjbEsNs9twmQnJllk1OIVmm0nnUYZ0R7f/6bJt4=",
-    "https://plugins.jetbrains.com/files/8327/704864/Minecraft_Development-2025.1-1.8.3.zip": "sha256-31AFL7rtpf52Amxn02/HPAzI0Iwww+EJe5OJK2yQqIo=",
+    "https://plugins.jetbrains.com/files/8327/718480/Minecraft_Development-2025.1-1.8.4.zip": "sha256-PNKG9qHZRrPDw95ZWs8gwkcomxFFLl5WEvCk6NR7gSk=",
     "https://plugins.jetbrains.com/files/8554/684425/featuresTrainer-243.24978.79.zip": "sha256-1oI8hw6YYhUzhfv5RjtlBFG0OvucqVs/XUXMioRIuzA=",
     "https://plugins.jetbrains.com/files/8554/716074/featuresTrainer-251.23774.436.zip": "sha256-P6ux6UgbjeJW3lF4w696bZ73zumY8hEm1iM98IsKgTQ=",
     "https://plugins.jetbrains.com/files/8607/673303/NixIDEA-0.4.0.17.zip": "sha256-OFisV6Vs/xlbDvchxfrREDVgVh7wcfGnot+zUrgQU6M=",
