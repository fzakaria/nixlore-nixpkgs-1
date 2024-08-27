From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] fityk: apply nixfmt
Date: Tue, 27 Aug 2024 01:12:15 +0000
Message-ID: <337609.patch.b72d8cde1c2c@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/b72d8cde1c2cf5d492b17805f7d148e65ceb4c95
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/fityk/default.nix            | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/science/misc/fityk/default.nix b/pkgs/applications/science/misc/fityk/default.nix
index b7e63c4a51f3..19ed84799b36 100644
--- a/pkgs/applications/science/misc/fityk/default.nix
+++ b/pkgs/applications/science/misc/fityk/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, wxGTK32
-, boost
-, lua
-, zlib
-, bzip2
-, xylib
-, readline
-, gnuplot
-, swig4
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  wxGTK32,
+  boost,
+  lua,
+  zlib,
+  bzip2,
+  xylib,
+  readline,
+  gnuplot,
+  swig4,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,9 +38,7 @@ stdenv.mkDerivation rec {
     swig4
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-std=c++11"
-  ];
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++11" ];
 
   meta = {
     description = "Curve fitting and peak fitting software";
