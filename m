From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/93] gnome.gnome-mahjongg: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:23 +0000
Message-ID: <333917.patch.6ab301dbe244@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/6ab301dbe244e69373fc96bf6e0571b75358ea68
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/gnome-mahjongg/default.nix    | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix b/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix
index 5d21f41e60dd..ce3a2402b9de 100644
--- a/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-mahjongg/default.nix
@@ -1,20 +1,21 @@
-{ stdenv
-, lib
-, fetchurl
-, pkg-config
-, gnome
-, gtk4
-, wrapGAppsHook4
-, libadwaita
-, librsvg
-, gettext
-, itstool
-, libxml2
-, meson
-, ninja
-, glib
-, vala
-, desktop-file-utils
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  gnome,
+  gtk4,
+  wrapGAppsHook4,
+  libadwaita,
+  librsvg,
+  gettext,
+  itstool,
+  libxml2,
+  meson,
+  ninja,
+  glib,
+  vala,
+  desktop-file-utils,
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
   version = "3.40.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.majorMinor version}/gnome-mahjongg-${version}.tar.xz";
     hash = "sha256-jtVO7K3jawgzaQb9jmyQKg1ve7u7Z2U8I5Vqa2MSI/Y=";
   };
 
@@ -48,8 +49,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-mahjongg";
+      attrPath = "gnome.gnome-mahjongg";
     };
   };
 
