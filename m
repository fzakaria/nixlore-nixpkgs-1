From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] free42: fix desktop icons
Date: Tue, 28 Jan 2025 10:06:39 +0000
Message-ID: <377520.patch.47c6ab8f4c19@nixpkgs.nixlore.dev>
In-Reply-To: <377520@nixpkgs.nixlore.dev>
References: <377520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377520/commits/47c6ab8f4c19220590b736d345a68c128a831abb
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index b51861886c61..fa3afdf1aadb 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       exec = "free42bin";
       type = "Application";
       comment = "A software clone of HP-42S Calculator";
+      icon = "free42";
       categories = [
         "Utility"
         "Calculator"
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       exec = "free42dec";
       type = "Application";
       comment = "A software clone of HP-42S Calculator";
+      icon = "free42";
       categories = [
         "Utility"
         "Calculator"
@@ -87,8 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -m644 gtk/README $out/share/doc/free42/README-GTK
     install -m644 README $out/share/doc/free42/README
 
-    install -m644 gtk/icon-48x48.xpm $out/share/icons/hicolor/48x48/apps
-    install -m644 gtk/icon-128x128.xpm $out/share/icons/hicolor/128x128/apps
+    install -m644 gtk/icon-48x48.xpm $out/share/icons/hicolor/48x48/apps/free42.xpm
+    install -m644 gtk/icon-128x128.xpm $out/share/icons/hicolor/128x128/apps/free42.xpm
     install -m644 skins/* $out/share/free42/skins
 
     runHook postInstall
