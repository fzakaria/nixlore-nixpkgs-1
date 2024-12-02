From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] etlegacy-unwrapped: autoformat nixfmt
Date: Mon, 02 Dec 2024 11:48:13 +0000
Message-ID: <361063.patch.59a78fb6055d@nixpkgs.nixlore.dev>
In-Reply-To: <361063@nixpkgs.nixlore.dev>
References: <361063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361063/commits/59a78fb6055d2b5a121a566bd7784b1e2f5c0b3d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/et/etlegacy-unwrapped/package.nix | 52 ++++++++++---------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index b675fb076c2e..f7e14dd8c3d3 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -1,26 +1,27 @@
-{ lib
-, stdenv
-, writeShellApplication
-, fetchFromGitHub
-, fetchpatch
-, cjson
-, cmake
-, git
-, makeBinaryWrapper
-, unzip
-, curl
-, freetype
-, glew
-, libjpeg
-, libogg
-, libpng
-, libtheora
-, lua5_4
-, minizip
-, openal
-, SDL2
-, sqlite
-, zlib
+{
+  lib,
+  stdenv,
+  writeShellApplication,
+  fetchFromGitHub,
+  fetchpatch,
+  cjson,
+  cmake,
+  git,
+  makeBinaryWrapper,
+  unzip,
+  curl,
+  freetype,
+  glew,
+  libjpeg,
+  libogg,
+  libpng,
+  libtheora,
+  lua5_4,
+  minizip,
+  openal,
+  SDL2,
+  sqlite,
+  zlib,
 }:
 let
   version = "2.83.1";
@@ -123,6 +124,9 @@ stdenv.mkDerivation {
       for the popular online FPS game Wolfenstein: Enemy Territory - whose
       gameplay is still considered unmatched by many, despite its great age.
     '';
-    maintainers = with lib.maintainers; [ ashleyghooper drupol ];
+    maintainers = with lib.maintainers; [
+      ashleyghooper
+      drupol
+    ];
   };
 }
