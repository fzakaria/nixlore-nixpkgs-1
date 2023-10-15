From: "Armando Ramirez" <armando.m.ramirez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lager sha
Date: Sun, 15 Oct 2023 03:03:43 +0000
Message-ID: <261146.patch.e3a502c4145d@nixpkgs.nixlore.dev>
In-Reply-To: <261146@nixpkgs.nixlore.dev>
References: <261146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261146/commits/e3a502c4145df39cc40d4b3bd0475fce8a8d39c4
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/generic.nix | 4 ++--
 pkgs/development/libraries/lager/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
index 62036d74edce..30c1be2b8baf 100644
--- a/pkgs/applications/graphics/krita/generic.nix
+++ b/pkgs/applications/graphics/krita/generic.nix
@@ -2,7 +2,7 @@
 , karchive, kconfig, kwidgetsaddons, kcompletion, kcoreaddons
 , kguiaddons, ki18n, kitemmodels, kitemviews, kwindowsystem
 , kio, kcrash, breeze-icons
-, boost, immer, libraw, fftw, eigen, exiv2, libheif, lcms2, gsl, openexr, giflib, libjxl
+, boost, immer, libraw, fftw, eigen, exiv2, lager, libheif, lcms2, gsl, openexr, giflib, libjxl
 , openjpeg, opencolorio, xsimd, poppler, curl, ilmbase, libmypaint, libwebp
 , qtmultimedia, qtx11extras, quazip, zug
 , python3Packages
@@ -26,7 +26,7 @@ mkDerivation rec {
   buildInputs = [
     karchive kconfig kwidgetsaddons kcompletion kcoreaddons kguiaddons
     ki18n kitemmodels kitemviews kwindowsystem kio kcrash breeze-icons
-    boost immer libraw fftw eigen exiv2 lcms2 gsl openexr libheif giflib libjxl
+    boost immer lager libraw fftw eigen exiv2 lcms2 gsl openexr libheif giflib libjxl
     openjpeg opencolorio poppler curl ilmbase libmypaint libwebp
     qtmultimedia qtx11extras quazip
     python3Packages.pyqt5
diff --git a/pkgs/development/libraries/lager/default.nix b/pkgs/development/libraries/lager/default.nix
index c8061710c973..45c859181a93 100644
--- a/pkgs/development/libraries/lager/default.nix
+++ b/pkgs/development/libraries/lager/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "arximboldi";
     repo = "lager";
     rev = "v${version}";
-    hash = "sha256-7xTMDhPIx1I1PiYNanGUsK8pdrWuemMWM7BW+NQs2BB=";
+    hash = "sha256-KTHrVV/186l4klwlcfDwFsKVoOVqWCUPzHnIbWuatbg=";
   };
 
   nativeBuildInputs = [ cmake ];
