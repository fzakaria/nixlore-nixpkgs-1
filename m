From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] attract-mode: format with `nixfmt-rfc-style`
Date: Thu, 01 Aug 2024 23:41:02 +0000
Message-ID: <331636.patch.7b2c57a072da@nixpkgs.nixlore.dev>
In-Reply-To: <331636@nixpkgs.nixlore.dev>
References: <331636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331636/commits/7b2c57a072daa15fa658b43d7799acefdd95a30a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attract-mode/package.nix | 30 +++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attract-mode/package.nix b/pkgs/by-name/at/attract-mode/package.nix
index 53765e927a0d..abf2dfe9b751 100644
--- a/pkgs/by-name/at/attract-mode/package.nix
+++ b/pkgs/by-name/at/attract-mode/package.nix
@@ -1,5 +1,19 @@
-{ expat, fetchFromGitHub, ffmpeg_4, fontconfig, freetype, libarchive, libjpeg
-, libGLU, libGL, openal, pkg-config, sfml, lib, stdenv, zlib
+{
+  expat,
+  fetchFromGitHub,
+  ffmpeg_4,
+  fontconfig,
+  freetype,
+  libarchive,
+  libjpeg,
+  libGLU,
+  libGL,
+  openal,
+  pkg-config,
+  sfml,
+  lib,
+  stdenv,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,7 +34,17 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    expat ffmpeg_4 fontconfig freetype libarchive libjpeg libGLU libGL openal sfml zlib
+    expat
+    ffmpeg_4
+    fontconfig
+    freetype
+    libarchive
+    libjpeg
+    libGLU
+    libGL
+    openal
+    sfml
+    zlib
   ];
 
   meta = with lib; {
