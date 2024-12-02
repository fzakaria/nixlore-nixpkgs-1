From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.mate-applets: 1.28.0 -> 1.28.1
Date: Mon, 02 Dec 2024 14:50:40 +0000
Message-ID: <361113.patch.2cf7ed414543@nixpkgs.nixlore.dev>
In-Reply-To: <361113@nixpkgs.nixlore.dev>
References: <361113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361113/commits/2cf7ed41454342cf12de20aac6f91a77e9aafc46
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mate-desktop/mate-applets/compare/v1.28.0...v1.28.1

This replaced GtkSourceView with GtkTextView.
---
 pkgs/desktops/mate/mate-applets/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/mate/mate-applets/default.nix b/pkgs/desktops/mate/mate-applets/default.nix
index a15fd0054b92..b598e453a95a 100644
--- a/pkgs/desktops/mate/mate-applets/default.nix
+++ b/pkgs/desktops/mate/mate-applets/default.nix
@@ -7,7 +7,6 @@
 , dbus-glib
 , glib
 , gtk3
-, gtksourceview4
 , gucharmap
 , libmateweather
 , libnl
@@ -27,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mate-applets";
-  version = "1.28.0";
+  version = "1.28.1";
 
   src = fetchurl {
     url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "G2vva9XTJvudyCj/kQ5LG5KUtGYMMR3ByQMQ/Zw1ZoY=";
+    sha256 = "pZZxQVJ9xbFy0yKmADwjruwlMWD2ULs2QwoG3a76fi4=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +43,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     dbus-glib
     gtk3
-    gtksourceview4
     gucharmap
     hicolor-icon-theme
     libgtop
