From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] xviewer: Move gdk-pixbuf, cinnamon-desktop to buildInputs
Date: Sun, 14 Jul 2024 16:09:42 +0000
Message-ID: <327144.patch.691fc20710e1@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/691fc20710e1b7fbfc1380e23b66e2c25827e8e8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index 6319d431545e..5185934eb5eb 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -36,9 +36,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cinnamon.cinnamon-desktop
     docbook_xsl
-    gdk-pixbuf
     gobject-introspection
     gtk-doc
     itstool
@@ -52,6 +50,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     exempi
+    gdk-pixbuf
     glib
     gtk3
     lcms2
@@ -60,6 +59,7 @@ stdenv.mkDerivation rec {
     libpeas
     librsvg
     libxml2
+    cinnamon.cinnamon-desktop
     cinnamon.xapp
   ];
 
