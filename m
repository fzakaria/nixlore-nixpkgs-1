From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] grilo-plugins, gnome-photos: don't use dleyna alias
Date: Sat, 19 Apr 2025 19:30:34 +0000
Message-ID: <400157.patch.15660118e124@nixpkgs.nixlore.dev>
In-Reply-To: <400157@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157/commits/15660118e124ad038a0ea812a099b007aedbd018
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-photos/package.nix  | 4 ++--
 pkgs/by-name/gr/grilo-plugins/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-photos/package.nix b/pkgs/by-name/gn/gnome-photos/package.nix
index 199fa1f21246..fd7399ee677c 100644
--- a/pkgs/by-name/gn/gnome-photos/package.nix
+++ b/pkgs/by-name/gn/gnome-photos/package.nix
@@ -6,7 +6,7 @@
   babl,
   dbus,
   desktop-file-utils,
-  dleyna-renderer,
+  dleyna,
   gdk-pixbuf,
   gegl,
   geocode-glib_2,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     babl
     dbus
-    dleyna-renderer
+    dleyna
     gdk-pixbuf
     gegl
     geocode-glib_2
diff --git a/pkgs/by-name/gr/grilo-plugins/package.nix b/pkgs/by-name/gr/grilo-plugins/package.nix
index 873886d95041..c2a798d39ec7 100644
--- a/pkgs/by-name/gr/grilo-plugins/package.nix
+++ b/pkgs/by-name/gr/grilo-plugins/package.nix
@@ -26,7 +26,7 @@
   json-glib,
   avahi,
   tinysparql,
-  dleyna-server,
+  dleyna,
   itstool,
   totem-pl-parser,
 }:
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     avahi
     libmediaart
     tinysparql
-    dleyna-server
+    dleyna
     gst_all_1.gstreamer
   ];
 
