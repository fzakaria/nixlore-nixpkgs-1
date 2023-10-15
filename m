From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] krita zug
Date: Sun, 15 Oct 2023 03:03:41 +0000
Message-ID: <261146.patch.f2eb09dfec51@nixpkgs.nixlore.dev>
In-Reply-To: <261146@nixpkgs.nixlore.dev>
References: <261146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261146/commits/f2eb09dfec5137e668c5d133f1279bbcdcaa88d9
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
index 68b4a3c434bf..62036d74edce 100644
--- a/pkgs/applications/graphics/krita/generic.nix
+++ b/pkgs/applications/graphics/krita/generic.nix
@@ -4,7 +4,7 @@
 , kio, kcrash, breeze-icons
 , boost, immer, libraw, fftw, eigen, exiv2, libheif, lcms2, gsl, openexr, giflib, libjxl
 , openjpeg, opencolorio, xsimd, poppler, curl, ilmbase, libmypaint, libwebp
-, qtmultimedia, qtx11extras, quazip
+, qtmultimedia, qtx11extras, quazip, zug
 , python3Packages
 , version
 , kde-channel
@@ -30,7 +30,7 @@ mkDerivation rec {
     openjpeg opencolorio poppler curl ilmbase libmypaint libwebp
     qtmultimedia qtx11extras quazip
     python3Packages.pyqt5
-    xsimd
+    xsimd zug
   ];
 
   env.NIX_CFLAGS_COMPILE = toString ([ "-I${ilmbase.dev}/include/OpenEXR" ]
