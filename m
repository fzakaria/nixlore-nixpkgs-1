From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] taisei: format with nixfmt
Date: Mon, 04 Nov 2024 19:35:47 +0000
Message-ID: <353696.patch.daf3bcfbd363@nixpkgs.nixlore.dev>
In-Reply-To: <353696@nixpkgs.nixlore.dev>
References: <353696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353696/commits/daf3bcfbd363375a492442d0e57c1e8318594302
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taisei/package.nix | 48 +++++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
index ee5712f7b7f6..fc3b99db6e0a 100644
--- a/pkgs/by-name/ta/taisei/package.nix
+++ b/pkgs/by-name/ta/taisei/package.nix
@@ -1,9 +1,23 @@
-{ lib, stdenv, fetchurl
-# Build depends
-, docutils, meson, ninja, pkg-config, python3
-# Runtime depends
-, glfw, SDL2, SDL2_mixer
-, cglm, freetype, libpng, libwebp, libzip, zlib
+{
+  lib,
+  stdenv,
+  fetchurl,
+  # Build depends
+  docutils,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  # Runtime depends
+  glfw,
+  SDL2,
+  SDL2_mixer,
+  cglm,
+  freetype,
+  libpng,
+  libwebp,
+  libzip,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,12 +30,23 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    docutils meson ninja pkg-config python3
+    docutils
+    meson
+    ninja
+    pkg-config
+    python3
   ];
 
   buildInputs = [
-    glfw SDL2 SDL2_mixer
-    cglm freetype libpng libwebp libzip zlib
+    glfw
+    SDL2
+    SDL2_mixer
+    cglm
+    freetype
+    libpng
+    libwebp
+    libzip
+    zlib
   ];
 
   patches = [ ./0001-lto-fix.patch ];
@@ -40,7 +65,10 @@ stdenv.mkDerivation rec {
       folklore.
     '';
     homepage = "https://taisei-project.org/";
-    license = [ licenses.mit licenses.cc-by-40 ];
+    license = [
+      licenses.mit
+      licenses.cc-by-40
+    ];
     maintainers = [ maintainers.lambda-11235 ];
     platforms = platforms.all;
   };
