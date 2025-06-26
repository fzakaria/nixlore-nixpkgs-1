From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove astsmtl as maintainer
Date: Thu, 26 Jun 2025 13:09:13 +0000
Message-ID: <420230.patch.06435cadd691@nixpkgs.nixlore.dev>
In-Reply-To: <420230@nixpkgs.nixlore.dev>
References: <420230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420230/commits/06435cadd6913019ad866518edf3e496e4fb7e16
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive for a few years.

(cherry picked from commit d606025d4b5ffad63f02781396c4bc79935a0ba8)
---
 pkgs/applications/audio/guitarix/default.nix        | 1 -
 pkgs/applications/misc/goldendict/default.nix       | 1 -
 pkgs/applications/networking/p2p/transmission/4.nix | 1 -
 pkgs/by-name/al/alienarena/package.nix              | 1 -
 pkgs/by-name/ap/apg/package.nix                     | 1 -
 pkgs/by-name/ca/caps/package.nix                    | 1 -
 pkgs/by-name/li/libcue/package.nix                  | 1 -
 pkgs/by-name/li/libmikmod/package.nix               | 1 -
 pkgs/by-name/m1/m17n_db/package.nix                 | 1 -
 pkgs/by-name/ma/mars/package.nix                    | 1 -
 pkgs/by-name/qu/quesoglc/package.nix                | 1 -
 pkgs/by-name/ry/rymcast/package.nix                 | 1 -
 pkgs/by-name/sa/sakura/package.nix                  | 1 -
 pkgs/by-name/sf/sfml_2/package.nix                  | 1 -
 pkgs/by-name/te/teeworlds/package.nix               | 1 -
 pkgs/by-name/te/terminus_font/package.nix           | 1 -
 pkgs/by-name/tr/transmission_3/package.nix          | 1 -
 pkgs/by-name/ur/urbanterror/package.nix             | 1 -
 pkgs/by-name/vt/vte/package.nix                     | 1 -
 pkgs/by-name/wa/warzone2100/package.nix             | 1 -
 pkgs/games/oilrush/default.nix                      | 1 -
 pkgs/games/warsow/default.nix                       | 1 -
 pkgs/games/warsow/engine.nix                        | 1 -
 pkgs/games/xonotic/default.nix                      | 1 -
 pkgs/misc/screensavers/slock/default.nix            | 1 -
 pkgs/servers/mpd/default.nix                        | 1 -
 pkgs/tools/inputmethods/m17n-lib/default.nix        | 1 -
 pkgs/tools/misc/qjoypad/default.nix                 | 1 -
 28 files changed, 28 deletions(-)

diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
index e565605721a8..35df0699b260 100644
--- a/pkgs/applications/audio/guitarix/default.nix
+++ b/pkgs/applications/audio/guitarix/default.nix
@@ -133,7 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/brummer10/guitarix";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      astsmtl
       lord-valen
     ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/misc/goldendict/default.nix b/pkgs/applications/misc/goldendict/default.nix
index 3a75f783aa51..241207e275c5 100644
--- a/pkgs/applications/misc/goldendict/default.nix
+++ b/pkgs/applications/misc/goldendict/default.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux ++ darwin;
     mainProgram = "goldendict";
     maintainers = with maintainers; [
-      astsmtl
       sikmir
     ];
     license = licenses.gpl3Plus;
diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 30614b8b7f1f..5a303aa17a94 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -228,7 +228,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
       mit
     ];
-    maintainers = with maintainers; [ astsmtl ];
     platforms = platforms.unix;
   };
 })
diff --git a/pkgs/by-name/al/alienarena/package.nix b/pkgs/by-name/al/alienarena/package.nix
index 06982ef32274..1ec09cacb767 100644
--- a/pkgs/by-name/al/alienarena/package.nix
+++ b/pkgs/by-name/al/alienarena/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation rec {
     homepage = "https://alienarena.org";
     # Engine is under GPLv2, everything else is under
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ astsmtl ];
     platforms = platforms.linux;
     hydraPlatforms = [ ];
   };
diff --git a/pkgs/by-name/ap/apg/package.nix b/pkgs/by-name/ap/apg/package.nix
index 67dd781e75f2..6e9f75e175fe 100644
--- a/pkgs/by-name/ap/apg/package.nix
+++ b/pkgs/by-name/ap/apg/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation {
     '';
     homepage = "https://github.com/wilx/apg";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ astsmtl ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ca/caps/package.nix b/pkgs/by-name/ca/caps/package.nix
index 4c58ee2c316c..1e37af40dbac 100644
--- a/pkgs/by-name/ca/caps/package.nix
+++ b/pkgs/by-name/ca/caps/package.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.quitte.de/dsp/caps.html";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.astsmtl ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/li/libcue/package.nix b/pkgs/by-name/li/libcue/package.nix
index e21cbea72161..b2daf4d239be 100644
--- a/pkgs/by-name/li/libcue/package.nix
+++ b/pkgs/by-name/li/libcue/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/lipnitsk/libcue";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ astsmtl ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index 4193e5e65e0c..04f8ba210dc6 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "https://mikmod.shlomifish.org/";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [
-      astsmtl
       lovek323
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/m1/m17n_db/package.nix b/pkgs/by-name/m1/m17n_db/package.nix
index a24093cb4b48..0102cb834d3f 100644
--- a/pkgs/by-name/m1/m17n_db/package.nix
+++ b/pkgs/by-name/m1/m17n_db/package.nix
@@ -36,6 +36,5 @@ stdenv.mkDerivation rec {
     }";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ astsmtl ];
   };
 }
diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
index b69fadb84de1..ee1d0ae00095 100644
--- a/pkgs/by-name/ma/mars/package.nix
+++ b/pkgs/by-name/ma/mars/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation {
     homepage = "https://mars-game.sourceforge.net/";
     description = "Game about fighting with ships in a 2D space setting";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.astsmtl ];
     platforms = lib.platforms.linux;
     mainProgram = "mars";
   };
diff --git a/pkgs/by-name/qu/quesoglc/package.nix b/pkgs/by-name/qu/quesoglc/package.nix
index caf85dd1e926..6bde1ed4e46e 100644
--- a/pkgs/by-name/qu/quesoglc/package.nix
+++ b/pkgs/by-name/qu/quesoglc/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://quesoglc.sourceforge.net/";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ astsmtl ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ry/rymcast/package.nix b/pkgs/by-name/ry/rymcast/package.nix
index 4f6fd4b060ae..26d8d851fd24 100644
--- a/pkgs/by-name/ry/rymcast/package.nix
+++ b/pkgs/by-name/ry/rymcast/package.nix
@@ -48,6 +48,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ astsmtl ];
   };
 }
diff --git a/pkgs/by-name/sa/sakura/package.nix b/pkgs/by-name/sa/sakura/package.nix
index 4b2687dd98a8..6b1f56587b2b 100644
--- a/pkgs/by-name/sa/sakura/package.nix
+++ b/pkgs/by-name/sa/sakura/package.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      astsmtl
       codyopel
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
index 577952e20064..eed96f2bed01 100644
--- a/pkgs/by-name/sf/sfml_2/package.nix
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
       It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
     '';
     license = lib.licenses.zlib;
-    maintainers = [ lib.maintainers.astsmtl ];
     platforms = lib.platforms.unix;
     badPlatforms = [
       # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
diff --git a/pkgs/by-name/te/teeworlds/package.nix b/pkgs/by-name/te/teeworlds/package.nix
index 22e9476f1e6d..6147fff6b7b0 100644
--- a/pkgs/by-name/te/teeworlds/package.nix
+++ b/pkgs/by-name/te/teeworlds/package.nix
@@ -142,7 +142,6 @@ stdenv.mkDerivation rec {
       # zlib src/engine/external/zlib/
     ];
     maintainers = with lib.maintainers; [
-      astsmtl
       Luflosi
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/te/terminus_font/package.nix b/pkgs/by-name/te/terminus_font/package.nix
index 9727a61e835b..7236c493bbcf 100644
--- a/pkgs/by-name/te/terminus_font/package.nix
+++ b/pkgs/by-name/te/terminus_font/package.nix
@@ -56,6 +56,5 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://terminus-font.sourceforge.net/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ astsmtl ];
   };
 }
diff --git a/pkgs/by-name/tr/transmission_3/package.nix b/pkgs/by-name/tr/transmission_3/package.nix
index 96530f98f980..99f4928a8c1c 100644
--- a/pkgs/by-name/tr/transmission_3/package.nix
+++ b/pkgs/by-name/tr/transmission_3/package.nix
@@ -170,7 +170,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://www.transmissionbt.com/";
     license = lib.licenses.gpl2Plus; # parts are under MIT
-    maintainers = with lib.maintainers; [ astsmtl ];
     platforms = lib.platforms.unix;
   };
 
diff --git a/pkgs/by-name/ur/urbanterror/package.nix b/pkgs/by-name/ur/urbanterror/package.nix
index fc54bcfc0901..9418695c9be8 100644
--- a/pkgs/by-name/ur/urbanterror/package.nix
+++ b/pkgs/by-name/ur/urbanterror/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation {
     '';
     mainProgram = "urbanterror";
     maintainers = with lib.maintainers; [
-      astsmtl
       drupol
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index d8a5c60284ca..4569a20e1fc9 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -164,7 +164,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [
-      astsmtl
       antono
     ];
     teams = [ teams.gnome ];
diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 972c3a4e2505..fc97e6d884da 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -141,7 +141,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wz2100.net";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
-      astsmtl
       fgaz
     ];
     platforms = platforms.all;
diff --git a/pkgs/games/oilrush/default.nix b/pkgs/games/oilrush/default.nix
index 080fd3053b1f..e68c990512be 100644
--- a/pkgs/games/oilrush/default.nix
+++ b/pkgs/games/oilrush/default.nix
@@ -130,7 +130,6 @@ stdenv.mkDerivation {
     '';
     homepage = "http://oilrush-game.com/";
     license = lib.licenses.unfree;
-    #maintainers = with lib.maintainers; [ astsmtl ];
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
diff --git a/pkgs/games/warsow/default.nix b/pkgs/games/warsow/default.nix
index 57fe262babd4..d586265e581e 100644
--- a/pkgs/games/warsow/default.nix
+++ b/pkgs/games/warsow/default.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.warsow.net";
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [
-      astsmtl
       abbradar
     ];
     platforms = warsow-engine.meta.platforms;
diff --git a/pkgs/games/warsow/engine.nix b/pkgs/games/warsow/engine.nix
index e2c4e3bd020a..4fa5dfad7e5b 100644
--- a/pkgs/games/warsow/engine.nix
+++ b/pkgs/games/warsow/engine.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation {
     homepage = "http://www.warsow.net";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
-      astsmtl
       abbradar
     ];
     platforms = platforms.linux;
diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 68687b9756a1..389418a1b152 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -64,7 +64,6 @@ let
     homepage = "https://www.xonotic.org/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      astsmtl
       zalakain
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
index 99c2372f09b9..235b9fac71a6 100644
--- a/pkgs/misc/screensavers/slock/default.nix
+++ b/pkgs/misc/screensavers/slock/default.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.mit;
     maintainers = with maintainers; [
-      astsmtl
       qusic
     ];
     platforms = platforms.linux;
diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index b80a481a3113..1ab72a4c2c48 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -270,7 +270,6 @@ let
         homepage = "https://www.musicpd.org/";
         license = licenses.gpl2Only;
         maintainers = with maintainers; [
-          astsmtl
           tobim
         ];
         platforms = platforms.unix;
diff --git a/pkgs/tools/inputmethods/m17n-lib/default.nix b/pkgs/tools/inputmethods/m17n-lib/default.nix
index f40be071b0b9..dbfb4fc7534b 100644
--- a/pkgs/tools/inputmethods/m17n-lib/default.nix
+++ b/pkgs/tools/inputmethods/m17n-lib/default.nix
@@ -32,6 +32,5 @@ stdenv.mkDerivation rec {
     description = "Multilingual text processing library (runtime)";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ astsmtl ];
   };
 }
diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
index e26bcf6d403c..7c16bd121bec 100644
--- a/pkgs/tools/misc/qjoypad/default.nix
+++ b/pkgs/tools/misc/qjoypad/default.nix
@@ -53,7 +53,6 @@ mkDerivation rec {
     '';
     homepage = "https://github.com/panzi/qjoypad/";
     license = lib.licenses.gpl2Only;
-    maintainers = with maintainers; [ astsmtl ];
     platforms = with platforms; linux;
     mainProgram = "qjoypad";
   };
