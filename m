From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] audacious: format with nixfmt-rfc-style
Date: Mon, 25 Nov 2024 17:31:19 +0000
Message-ID: <359063.patch.5a39f9caaabb@nixpkgs.nixlore.dev>
In-Reply-To: <359063@nixpkgs.nixlore.dev>
References: <359063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359063/commits/5a39f9caaabbd519ceb9267ec1133cfe855709b8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/audacious/default.nix | 33 +++++++++++--------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/audio/audacious/default.nix b/pkgs/applications/audio/audacious/default.nix
index deed9e3684ad..953569575b20 100644
--- a/pkgs/applications/audio/audacious/default.nix
+++ b/pkgs/applications/audio/audacious/default.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, audacious-plugins
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, qtbase
-, qtsvg
-, qtwayland
-, wrapQtAppsHook
+{
+  lib,
+  stdenv,
+  audacious-plugins,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  qtbase,
+  qtsvg,
+  qtwayland,
+  wrapQtAppsHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,14 +51,18 @@ stdenv.mkDerivation rec {
     homepage = "https://audacious-media-player.org";
     downloadPage = "https://github.com/audacious-media-player/audacious";
     mainProgram = "audacious";
-    maintainers = with lib.maintainers; [ ramkromberg ttuegel thiagokokada ];
+    maintainers = with lib.maintainers; [
+      ramkromberg
+      ttuegel
+      thiagokokada
+    ];
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
       bsd2
-      bsd3 #https://github.com/audacious-media-player/audacious/blob/master/COPYING
+      bsd3 # https://github.com/audacious-media-player/audacious/blob/master/COPYING
       gpl2
       gpl3
-      lgpl2Plus #http://redmine.audacious-media-player.org/issues/46
+      lgpl2Plus # http://redmine.audacious-media-player.org/issues/46
     ];
   };
 }
