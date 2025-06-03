From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use https when meta.homepage redirects to https
Date: Tue, 03 Jun 2025 19:02:18 +0000
Message-ID: <413687.patch.a969291ab1d2@nixpkgs.nixlore.dev>
In-Reply-To: <413687@nixpkgs.nixlore.dev>
References: <413687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413687/commits/a969291ab1d200012e9a5c0a4f32839a0bce7fad
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/yacreader/default.nix            | 2 +-
 pkgs/applications/misc/lyx/default.nix                      | 2 +-
 pkgs/applications/science/math/mathematica/default.nix      | 2 +-
 pkgs/applications/video/vdr/default.nix                     | 2 +-
 pkgs/by-name/ba/bakoma_ttf/package.nix                      | 2 +-
 pkgs/by-name/bl/bleachbit/package.nix                       | 2 +-
 pkgs/by-name/ca/catdvi/package.nix                          | 2 +-
 pkgs/by-name/ej/ejs/package.nix                             | 2 +-
 pkgs/by-name/ek/ekho/package.nix                            | 2 +-
 pkgs/by-name/el/elvis/package.nix                           | 2 +-
 pkgs/by-name/fl/flamegraph/package.nix                      | 2 +-
 pkgs/by-name/fl/fluxbox/package.nix                         | 2 +-
 pkgs/by-name/fu/fusionInventory/package.nix                 | 2 +-
 pkgs/by-name/ga/galculator/package.nix                      | 2 +-
 pkgs/by-name/ga/galen/package.nix                           | 2 +-
 pkgs/by-name/ga/gambit-project/package.nix                  | 2 +-
 pkgs/by-name/ge/geant4/package.nix                          | 2 +-
 pkgs/by-name/gf/gfie/package.nix                            | 2 +-
 pkgs/by-name/gk/gkrellm/package.nix                         | 2 +-
 pkgs/by-name/he/hex-a-hop/package.nix                       | 2 +-
 pkgs/by-name/li/libdivecomputer/package.nix                 | 2 +-
 pkgs/by-name/ma/makemkv/package.nix                         | 2 +-
 pkgs/by-name/ma/matrix-brandy/package.nix                   | 2 +-
 pkgs/by-name/me/merkaartor/package.nix                      | 2 +-
 pkgs/by-name/on/oncall/package.nix                          | 2 +-
 pkgs/by-name/pe/perseus/package.nix                         | 2 +-
 pkgs/by-name/pi/pixman/package.nix                          | 2 +-
 pkgs/by-name/po/pocl/package.nix                            | 2 +-
 pkgs/by-name/se/selendroid/package.nix                      | 2 +-
 pkgs/by-name/su/substudy/package.nix                        | 2 +-
 pkgs/by-name/sy/synfigstudio/package.nix                    | 2 +-
 pkgs/by-name/te/tet/package.nix                             | 2 +-
 pkgs/by-name/wa/wallabag/package.nix                        | 2 +-
 pkgs/by-name/xc/xcowsay/package.nix                         | 2 +-
 pkgs/development/libraries/cxxtest/default.nix              | 2 +-
 pkgs/development/libraries/pcre/default.nix                 | 2 +-
 pkgs/development/python-modules/i-pi/default.nix            | 2 +-
 pkgs/development/python-modules/supervisor/default.nix      | 2 +-
 pkgs/development/python-modules/xstatic-bootbox/default.nix | 2 +-
 pkgs/development/tools/alloy/default.nix                    | 4 ++--
 pkgs/servers/dns/nsd/default.nix                            | 2 +-
 pkgs/top-level/perl-packages.nix                            | 2 +-
 42 files changed, 43 insertions(+), 43 deletions(-)

diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
index dcde6f9ae3ee..d66f9957aeb1 100644
--- a/pkgs/applications/graphics/yacreader/default.nix
+++ b/pkgs/applications/graphics/yacreader/default.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Comic reader for cross-platform reading and managing your digital comic collection";
-    homepage = "http://www.yacreader.com";
+    homepage = "https://www.yacreader.com";
     license = lib.licenses.gpl3;
     mainProgram = "YACReader";
     maintainers = [ ];
diff --git a/pkgs/applications/misc/lyx/default.nix b/pkgs/applications/misc/lyx/default.nix
index 62b7d58859d6..8a89807bd6fe 100644
--- a/pkgs/applications/misc/lyx/default.nix
+++ b/pkgs/applications/misc/lyx/default.nix
@@ -54,7 +54,7 @@ mkDerivation rec {
 
   meta = with lib; {
     description = "WYSIWYM frontend for LaTeX, DocBook";
-    homepage = "http://www.lyx.org";
+    homepage = "https://www.lyx.org";
     license = licenses.gpl2Plus;
     maintainers = [ maintainers.vcunat ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 6ce5ee7a4eb0..278d92a49a4e 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -72,7 +72,7 @@ callPackage ./generic.nix {
   );
   meta = with lib; {
     description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
+    homepage = "https://www.wolfram.com/mathematica/";
     license = licenses.unfree;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [
diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
index 0b80ad8186b2..9d776fd67047 100644
--- a/pkgs/applications/video/vdr/default.nix
+++ b/pkgs/applications/video/vdr/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "http://www.tvdr.de/";
+    homepage = "https://www.tvdr.de/";
     description = "Video Disc Recorder";
     maintainers = [ maintainers.ck3d ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/ba/bakoma_ttf/package.nix b/pkgs/by-name/ba/bakoma_ttf/package.nix
index fa3e0e40f773..f941343fb170 100644
--- a/pkgs/by-name/ba/bakoma_ttf/package.nix
+++ b/pkgs/by-name/ba/bakoma_ttf/package.nix
@@ -21,6 +21,6 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "TrueType versions of the Computer Modern and AMS TeX Fonts";
-    homepage = "http://www.ctan.org/tex-archive/fonts/cm/ps-type1/bakoma/ttf/";
+    homepage = "https://www.ctan.org/tex-archive/fonts/cm/ps-type1/bakoma/ttf/";
   };
 }
diff --git a/pkgs/by-name/bl/bleachbit/package.nix b/pkgs/by-name/bl/bleachbit/package.nix
index 44290eb6c51f..83fe2c62eb06 100644
--- a/pkgs/by-name/bl/bleachbit/package.nix
+++ b/pkgs/by-name/bl/bleachbit/package.nix
@@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
   strictDeps = false;
 
   meta = with lib; {
-    homepage = "http://bleachbit.sourceforge.net";
+    homepage = "https://bleachbit.sourceforge.net";
     description = "Program to clean your computer";
     longDescription = "BleachBit helps you easily clean your computer to free space and maintain privacy.";
     license = licenses.gpl3;
diff --git a/pkgs/by-name/ca/catdvi/package.nix b/pkgs/by-name/ca/catdvi/package.nix
index f6c3becb41fd..cdbe3bddc5b5 100644
--- a/pkgs/by-name/ca/catdvi/package.nix
+++ b/pkgs/by-name/ca/catdvi/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   meta = with lib; {
-    homepage = "http://catdvi.sourceforge.net";
+    homepage = "https://catdvi.sourceforge.net";
     description = "DVI to plain text translator";
     license = licenses.gpl2Plus;
     maintainers = [ ];
diff --git a/pkgs/by-name/ej/ejs/package.nix b/pkgs/by-name/ej/ejs/package.nix
index 90934f9002ec..60737a1dbf6f 100644
--- a/pkgs/by-name/ej/ejs/package.nix
+++ b/pkgs/by-name/ej/ejs/package.nix
@@ -29,7 +29,7 @@ buildNpmPackage {
 
   meta = {
     description = "Embedded JavaScript templates";
-    homepage = "http://ejs.co";
+    homepage = "https://ejs.co";
     license = lib.licenses.asl20;
     mainProgram = "ejs";
     maintainers = with lib.maintainers; [ momeemt ];
diff --git a/pkgs/by-name/ek/ekho/package.nix b/pkgs/by-name/ek/ekho/package.nix
index 13f62d3fe065..5eb0b9662ec7 100644
--- a/pkgs/by-name/ek/ekho/package.nix
+++ b/pkgs/by-name/ek/ekho/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Chinese text-to-speech software";
-    homepage = "http://www.eguidedog.net/ekho.php";
+    homepage = "https://www.eguidedog.net/ekho.php";
     longDescription = ''
       Ekho (余音) is a free, open source and multilingual text-to-speech (TTS)
       software. It supports Cantonese (Chinese dialect spoken in Hong Kong and
diff --git a/pkgs/by-name/el/elvis/package.nix b/pkgs/by-name/el/elvis/package.nix
index ce4c70ee3085..6804167f09a3 100644
--- a/pkgs/by-name/el/elvis/package.nix
+++ b/pkgs/by-name/el/elvis/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://elvis.the-little-red-haired-girl.org/";
+    homepage = "https://elvis.the-little-red-haired-girl.org/";
     description = "Vi clone for Unix and other operating systems";
     license = lib.licenses.free;
     mainProgram = "elvis";
diff --git a/pkgs/by-name/fl/flamegraph/package.nix b/pkgs/by-name/fl/flamegraph/package.nix
index 762cfb68c8d1..520f6c286657 100644
--- a/pkgs/by-name/fl/flamegraph/package.nix
+++ b/pkgs/by-name/fl/flamegraph/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
       cddl
       gpl2Plus
     ];
-    homepage = "http://www.brendangregg.com/flamegraphs.html";
+    homepage = "https://www.brendangregg.com/flamegraphs.html";
     description = "Visualization for profiled code";
     mainProgram = "flamegraph.pl";
     platforms = platforms.unix;
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 791e05b57669..a65978083289 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
       fast, desktop experience. It is written in C++ and licensed
       under MIT license.
     '';
-    homepage = "http://fluxbox.org/";
+    homepage = "https://fluxbox.org/";
     license = licenses.mit;
     maintainers = [ ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/fu/fusionInventory/package.nix b/pkgs/by-name/fu/fusionInventory/package.nix
index 4c73b269217c..f07e449bab80 100644
--- a/pkgs/by-name/fu/fusionInventory/package.nix
+++ b/pkgs/by-name/fu/fusionInventory/package.nix
@@ -97,7 +97,7 @@ perlPackages.buildPerlPackage rec {
   outputs = [ "out" ];
 
   meta = with lib; {
-    homepage = "http://www.fusioninventory.org";
+    homepage = "https://www.fusioninventory.org";
     description = "FusionInventory unified Agent for UNIX, Linux, Windows and MacOSX";
     license = lib.licenses.gpl2Only;
     maintainers = [ maintainers.phile314 ];
diff --git a/pkgs/by-name/ga/galculator/package.nix b/pkgs/by-name/ga/galculator/package.nix
index 4f86d789a1aa..08458baca22d 100644
--- a/pkgs/by-name/ga/galculator/package.nix
+++ b/pkgs/by-name/ga/galculator/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = false;
 
   meta = {
-    homepage = "http://galculator.sourceforge.net/";
+    homepage = "https://galculator.sourceforge.net/";
     description = "GTK algebraic and RPN calculator";
     longDescription = ''
       galculator is a GTK-based calculator. Its main features include:
diff --git a/pkgs/by-name/ga/galen/package.nix b/pkgs/by-name/ga/galen/package.nix
index 863f8a77636d..4f604e82418f 100644
--- a/pkgs/by-name/ga/galen/package.nix
+++ b/pkgs/by-name/ga/galen/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://galenframework.com";
+    homepage = "https://galenframework.com";
     description = "Automated layout testing for websites";
     mainProgram = "galen";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
index cb3d63379136..72e5d77136c3 100644
--- a/pkgs/by-name/ga/gambit-project/package.nix
+++ b/pkgs/by-name/ga/gambit-project/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Open-source collection of tools for doing computation in game theory";
-    homepage = "http://www.gambit-project.org";
+    homepage = "https://www.gambit-project.org";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ t4ccer ];
     platforms = with lib.platforms; unix ++ windows;
diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index d06e2b8e39f3..8f0ad718f4e7 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -147,7 +147,7 @@ stdenv.mkDerivation rec {
       Its areas of application include high energy, nuclear and accelerator physics, as well as studies in medical and space science.
       The two main reference papers for Geant4 are published in Nuclear Instruments and Methods in Physics Research A 506 (2003) 250-303, and IEEE Transactions on Nuclear Science 53 No. 1 (2006) 270-278.
     '';
-    homepage = "http://www.geant4.org";
+    homepage = "https://www.geant4.org";
     license = licenses.g4sl;
     maintainers = with maintainers; [
       omnipotententity
diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
index acd0a99a4de4..efd8202a761e 100644
--- a/pkgs/by-name/gf/gfie/package.nix
+++ b/pkgs/by-name/gf/gfie/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Powerful open source image editor, especially suitable for creating icons, cursors, animations and icon libraries";
-    homepage = "http://greenfishsoftware.org/gfie.php";
+    homepage = "https://greenfishsoftware.org/gfie.php";
     license = with lib.licenses; [ gpl3 ];
     maintainers = with lib.maintainers; [ pluiedev ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/gk/gkrellm/package.nix b/pkgs/by-name/gk/gkrellm/package.nix
index aada0333d9d8..99bdbe267416 100644
--- a/pkgs/by-name/gk/gkrellm/package.nix
+++ b/pkgs/by-name/gk/gkrellm/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
       supports applying themes to match its appearance to your window
       manager, Gtk, or any other theme.
     '';
-    homepage = "http://gkrellm.srcbox.net";
+    homepage = "https://gkrellm.srcbox.net";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/he/hex-a-hop/package.nix b/pkgs/by-name/he/hex-a-hop/package.nix
index 8cb03266da08..8581262f850f 100644
--- a/pkgs/by-name/he/hex-a-hop/package.nix
+++ b/pkgs/by-name/he/hex-a-hop/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Puzzle game based on hexagonal tiles";
     mainProgram = "hex-a-hop";
-    homepage = "http://hexahop.sourceforge.net";
+    homepage = "https://hexahop.sourceforge.net";
     license = with lib.licenses; [
       gpl2Plus # Main code
       cc-by-30 # Assets
diff --git a/pkgs/by-name/li/libdivecomputer/package.nix b/pkgs/by-name/li/libdivecomputer/package.nix
index e2ac2746af6a..e81111f4a800 100644
--- a/pkgs/by-name/li/libdivecomputer/package.nix
+++ b/pkgs/by-name/li/libdivecomputer/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = with lib; {
-    homepage = "http://www.libdivecomputer.org";
+    homepage = "https://www.libdivecomputer.org";
     description = "Cross-platform and open source library for communication with dive computers from various manufacturers";
     mainProgram = "dctool";
     maintainers = [ maintainers.mguentner ];
diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index a664daaeb4d5..776d387ac61c 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -130,7 +130,7 @@ libsForQt5.mkDerivation {
       licenses.unfree
       licenses.lgpl21
     ];
-    homepage = "http://makemkv.com";
+    homepage = "https://makemkv.com";
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ jchw ];
   };
diff --git a/pkgs/by-name/ma/matrix-brandy/package.nix b/pkgs/by-name/ma/matrix-brandy/package.nix
index 7c46b34b6c77..4d768943462d 100644
--- a/pkgs/by-name/ma/matrix-brandy/package.nix
+++ b/pkgs/by-name/ma/matrix-brandy/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
-    homepage = "http://brandy.matrixnetwork.co.uk/";
+    homepage = "https://brandy.matrixnetwork.co.uk/";
     description = "Matrix Brandy BASIC VI for Linux, Windows, MacOSX";
     mainProgram = "brandy";
     license = licenses.gpl2Plus;
diff --git a/pkgs/by-name/me/merkaartor/package.nix b/pkgs/by-name/me/merkaartor/package.nix
index 8d3abd715a43..c56f9ce4b8a1 100644
--- a/pkgs/by-name/me/merkaartor/package.nix
+++ b/pkgs/by-name/me/merkaartor/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "OpenStreetMap editor";
-    homepage = "http://merkaartor.be/";
+    homepage = "https://merkaartor.be/";
     license = lib.licenses.gpl2Plus;
     mainProgram = "merkaartor";
     maintainers = with lib.maintainers; [ sikmir ];
diff --git a/pkgs/by-name/on/oncall/package.nix b/pkgs/by-name/on/oncall/package.nix
index bfa1578ce7d5..f2f246aceb85 100644
--- a/pkgs/by-name/on/oncall/package.nix
+++ b/pkgs/by-name/on/oncall/package.nix
@@ -101,7 +101,7 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = {
     description = "Calendar web-app designed for scheduling and managing on-call shifts";
-    homepage = "http://oncall.tools";
+    homepage = "https://oncall.tools";
     changelog = "https://github.com/linkedin/oncall/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ onny ];
diff --git a/pkgs/by-name/pe/perseus/package.nix b/pkgs/by-name/pe/perseus/package.nix
index 4b39d2e91395..8e83890ea2f9 100644
--- a/pkgs/by-name/pe/perseus/package.nix
+++ b/pkgs/by-name/pe/perseus/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
       around datasets arising from point samples, images, distance
       matrices and so forth.
     '';
-    homepage = "http://people.maths.ox.ac.uk/nanda/perseus/index.html";
+    homepage = "https://people.maths.ox.ac.uk/nanda/perseus/index.html";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ erikryb ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index dcf1fad292eb..94d742f374e3 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    homepage = "http://pixman.org";
+    homepage = "https://pixman.org";
     description = "Low-level library for pixel manipulation";
     license = licenses.mit;
     platforms = platforms.all;
diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 671b6592bb2f..f9d70e39c395 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "portable open source (MIT-licensed) implementation of the OpenCL standard";
-    homepage = "http://portablecl.org";
+    homepage = "https://portablecl.org";
     changelog = "https://github.com/pocl/pocl/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/se/selendroid/package.nix b/pkgs/by-name/se/selendroid/package.nix
index 170ef05845b4..c8bf6602a6d6 100644
--- a/pkgs/by-name/se/selendroid/package.nix
+++ b/pkgs/by-name/se/selendroid/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    homepage = "http://selendroid.io/";
+    homepage = "https://selendroid.io/";
     description = "Test automation for native or hybrid Android apps and the mobile web";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.all;
diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
index ea1a89dac4dc..681ea499573d 100644
--- a/pkgs/by-name/su/substudy/package.nix
+++ b/pkgs/by-name/su/substudy/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Learn foreign languages using audio and subtitles extracted from video files";
-    homepage = "http://www.randomhacks.net/substudy";
+    homepage = "https://www.randomhacks.net/substudy";
     license = licenses.asl20;
     mainProgram = "substudy";
     maintainers = with maintainers; [ paveloom ];
diff --git a/pkgs/by-name/sy/synfigstudio/package.nix b/pkgs/by-name/sy/synfigstudio/package.nix
index c8dfde12d0c5..1305449b2c69 100644
--- a/pkgs/by-name/sy/synfigstudio/package.nix
+++ b/pkgs/by-name/sy/synfigstudio/package.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "2D animation program";
-    homepage = "http://www.synfig.org";
+    homepage = "https://www.synfig.org";
     license = licenses.gpl3Plus;
     maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
diff --git a/pkgs/by-name/te/tet/package.nix b/pkgs/by-name/te/tet/package.nix
index 017e57547d72..f7bf33c98e13 100644
--- a/pkgs/by-name/te/tet/package.nix
+++ b/pkgs/by-name/te/tet/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation ({
 
   meta = {
     description = "Test Environment Toolkit is used in test applications like The Open Group's UNIX Certification program and the Free Standards Group's LSB Certification program";
-    homepage = "http://tetworks.opengroup.org/Products/tet.htm";
+    homepage = "https://tetworks.opengroup.org/Products/tet.htm";
     license = lib.licenses.artistic1;
     platforms = lib.platforms.unix;
     maintainers = [ ];
diff --git a/pkgs/by-name/wa/wallabag/package.nix b/pkgs/by-name/wa/wallabag/package.nix
index 8507debfb3f9..5080e1241ac5 100644
--- a/pkgs/by-name/wa/wallabag/package.nix
+++ b/pkgs/by-name/wa/wallabag/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
       It extracts content so that you can read it when you have time.
     '';
     license = licenses.mit;
-    homepage = "http://wallabag.org";
+    homepage = "https://wallabag.org";
     changelog = "https://github.com/wallabag/wallabag/releases/tag/${version}";
     maintainers = with maintainers; [ schneefux ];
     platforms = platforms.all;
diff --git a/pkgs/by-name/xc/xcowsay/package.nix b/pkgs/by-name/xc/xcowsay/package.nix
index 0802fe96c877..9d002fbcdbb2 100644
--- a/pkgs/by-name/xc/xcowsay/package.nix
+++ b/pkgs/by-name/xc/xcowsay/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://www.doof.me.uk/xcowsay";
+    homepage = "https://www.doof.me.uk/xcowsay";
     description = "Tool to display a cute cow and messages";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ das_j ];
diff --git a/pkgs/development/libraries/cxxtest/default.nix b/pkgs/development/libraries/cxxtest/default.nix
index 187a9c8470ab..b33ebe91bece 100644
--- a/pkgs/development/libraries/cxxtest/default.nix
+++ b/pkgs/development/libraries/cxxtest/default.nix
@@ -43,7 +43,7 @@ buildPythonApplication rec {
   dontWrapPythonPrograms = true;
 
   meta = with lib; {
-    homepage = "http://github.com/CxxTest/cxxtest";
+    homepage = "https://github.com/CxxTest/cxxtest";
     description = "Unit testing framework for C++";
     mainProgram = "cxxtestgen";
     license = licenses.lgpl3;
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index ac6f192e3706..e335a0d3068e 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     '';
 
   meta = {
-    homepage = "http://www.pcre.org/";
+    homepage = "https://www.pcre.org/";
     description = "Library for Perl Compatible Regular Expressions";
     license = lib.licenses.bsd3;
 
diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
index 325dfebbbd41..a2fec769a594 100644
--- a/pkgs/development/python-modules/i-pi/default.nix
+++ b/pkgs/development/python-modules/i-pi/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage rec {
       gpl3Only
       mit
     ];
-    homepage = "http://ipi-code.org/";
+    homepage = "https://ipi-code.org/";
     platforms = platforms.linux;
     maintainers = [ maintainers.sheepforce ];
   };
diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
index f6c58350610b..61ec354edeb8 100644
--- a/pkgs/development/python-modules/supervisor/default.nix
+++ b/pkgs/development/python-modules/supervisor/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "System for controlling process state under UNIX";
-    homepage = "http://supervisord.org/";
+    homepage = "https://supervisord.org/";
     changelog = "https://github.com/Supervisor/supervisor/blob/${version}/CHANGES.rst";
     license = licenses.free; # http://www.repoze.org/LICENSE.txt
     maintainers = with maintainers; [ zimbatm ];
diff --git a/pkgs/development/python-modules/xstatic-bootbox/default.nix b/pkgs/development/python-modules/xstatic-bootbox/default.nix
index 419e05188930..7dc54dc30748 100644
--- a/pkgs/development/python-modules/xstatic-bootbox/default.nix
+++ b/pkgs/development/python-modules/xstatic-bootbox/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    homepage = "http://bootboxjs.com";
+    homepage = "https://bootboxjs.com";
     description = "Bootboxjs packaged static files for python";
     license = licenses.mit;
     maintainers = with maintainers; [ makefu ];
diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 170c1705bd34..3bfc729b15ed 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -58,8 +58,8 @@ let
           finds structures that satisfy them. Structures are displayed graphically,
           and their appearance can be customized for the domain at hand.
         '';
-        homepage = "http://alloytools.org/";
-        downloadPage = "http://alloytools.org/download.html";
+        homepage = "https://alloytools.org/";
+        downloadPage = "https://alloytools.org/download.html";
         sourceProvenance = with sourceTypes; [ binaryBytecode ];
         license = licenses.mit;
         platforms = platforms.unix;
diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
index 68ca82a57dfb..5f0d784f6c45 100644
--- a/pkgs/servers/dns/nsd/default.nix
+++ b/pkgs/servers/dns/nsd/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    homepage = "http://www.nlnetlabs.nl";
+    homepage = "https://www.nlnetlabs.nl";
     description = "Authoritative only, high performance, simple and open source name server";
     license = licenses.bsd3;
     platforms = platforms.unix;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a3497aea8bbd..6d9f31dc446f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9495,7 +9495,7 @@ with self;
     doCheck = false;
     meta = {
       description = "Code coverage metrics for Perl";
-      homepage = "http://www.pjcj.net/perl.html";
+      homepage = "https://www.pjcj.net/perl.html";
       license = with lib.licenses; [
         artistic1
         gpl1Plus
