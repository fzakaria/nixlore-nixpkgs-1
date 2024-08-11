From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/93] gnome.aisleriot: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:11 +0000
Message-ID: <333917.patch.82d86ea422fd@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/82d86ea422fd8e0c31cf21ea84660e31a8459d40
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/aisleriot/default.nix         | 40 +++++++++----------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/desktops/gnome/games/aisleriot/default.nix b/pkgs/desktops/gnome/games/aisleriot/default.nix
index 4e995a5098d1..8f9d2bee5c92 100644
--- a/pkgs/desktops/gnome/games/aisleriot/default.nix
+++ b/pkgs/desktops/gnome/games/aisleriot/default.nix
@@ -1,19 +1,20 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, gitUpdater
-, pkg-config
-, itstool
-, gtk3
-, wrapGAppsHook3
-, meson
-, librsvg
-, libxml2
-, desktop-file-utils
-, guile
-, libcanberra-gtk3
-, ninja
-, yelp-tools
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  pkg-config,
+  itstool,
+  gtk3,
+  wrapGAppsHook3,
+  meson,
+  librsvg,
+  libxml2,
+  desktop-file-utils,
+  guile,
+  libcanberra-gtk3,
+  ninja,
+  yelp-tools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,13 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs src/lib/meson_compileschemas.py
   '';
 
-  mesonFlags = [
-    "-Dtheme_kde=false"
-  ];
+  mesonFlags = [ "-Dtheme_kde=false" ];
 
   passthru = {
-    updateScript = gitUpdater {
-    };
+    updateScript = gitUpdater { };
   };
 
   meta = with lib; {
