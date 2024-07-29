From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pavucontrol: format with nixfmt-rfc-style
Date: Mon, 29 Jul 2024 14:40:16 +0000
Message-ID: <330873.patch.af832f8ceb0c@nixpkgs.nixlore.dev>
In-Reply-To: <330873@nixpkgs.nixlore.dev>
References: <330873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330873/commits/af832f8ceb0caae69d95532c8f15ba8b9c27eab4
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pavucontrol/default.nix             | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
index f6b8d20f91d2..074ba705ca97 100644
--- a/pkgs/applications/audio/pavucontrol/default.nix
+++ b/pkgs/applications/audio/pavucontrol/default.nix
@@ -1,15 +1,16 @@
-{ fetchurl
-, lib
-, stdenv
-, pkg-config
-, intltool
-, libpulseaudio
-, gtkmm3
-, libsigcxx
-, libcanberra-gtk3
-, json-glib
-, adwaita-icon-theme
-, wrapGAppsHook3
+{
+  fetchurl,
+  lib,
+  stdenv,
+  pkg-config,
+  intltool,
+  libpulseaudio,
+  gtkmm3,
+  libsigcxx,
+  libcanberra-gtk3,
+  json-glib,
+  adwaita-icon-theme,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +31,11 @@ stdenv.mkDerivation rec {
     adwaita-icon-theme
   ];
 
-  nativeBuildInputs = [ pkg-config intltool wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    wrapGAppsHook3
+  ];
 
   configureFlags = [ "--disable-lynx" ];
 
