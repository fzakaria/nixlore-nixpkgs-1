From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove eclairevoyant
Date: Tue, 10 Sep 2024 19:17:18 +0000
Message-ID: <341075.patch.49f7e34d6e7d@nixpkgs.nixlore.dev>
In-Reply-To: <341075@nixpkgs.nixlore.dev>
References: <341075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341075/commits/49f7e34d6e7d4e9bd786fb25ab93b6cc5722f188
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ------
 maintainers/team-list.nix                                   | 1 -
 nixos/tests/swayfx.nix                                      | 2 +-
 pkgs/applications/misc/openbangla-keyboard/default.nix      | 2 +-
 pkgs/applications/misc/redshift/default.nix                 | 2 +-
 pkgs/applications/misc/sunwait/default.nix                  | 2 +-
 pkgs/applications/networking/dropbox/cli.nix                | 2 +-
 pkgs/applications/networking/dropbox/default.nix            | 2 +-
 .../instant-messengers/signal-desktop/generic.nix           | 1 -
 pkgs/applications/video/obs-studio/default.nix              | 2 +-
 pkgs/by-name/an/ansel/package.nix                           | 2 +-
 pkgs/by-name/an/anyrun/package.nix                          | 2 +-
 pkgs/by-name/ch/chrysalis/package.nix                       | 1 -
 pkgs/by-name/co/connman/package.nix                         | 2 +-
 pkgs/by-name/co/converseen/package.nix                      | 2 +-
 pkgs/by-name/di/discordchatexporter-cli/package.nix         | 2 +-
 pkgs/by-name/ew/eww/package.nix                             | 1 -
 pkgs/by-name/fi/fireplace/package.nix                       | 1 -
 pkgs/by-name/fn/fnott/package.nix                           | 1 -
 pkgs/by-name/ge/geist-font/package.nix                      | 2 +-
 pkgs/by-name/ha/hayabusa/package.nix                        | 2 +-
 pkgs/by-name/li/librewolf-bin/package.nix                   | 2 +-
 pkgs/by-name/no/nomnatong/package.nix                       | 2 +-
 pkgs/by-name/pr/previewqt/package.nix                       | 2 +-
 pkgs/by-name/ri/rippkgs/package.nix                         | 2 +-
 pkgs/by-name/sa/salut/package.nix                           | 2 +-
 pkgs/by-name/sc/scenefx/package.nix                         | 2 +-
 pkgs/by-name/so/sov/package.nix                             | 2 +-
 pkgs/by-name/ss/sshesame/package.nix                        | 2 +-
 pkgs/by-name/su/sunpaper/package.nix                        | 2 +-
 pkgs/by-name/sw/sway-easyfocus/package.nix                  | 2 +-
 pkgs/by-name/sw/swayfx-unwrapped/package.nix                | 1 -
 pkgs/by-name/sw/swipe-guess/package.nix                     | 2 +-
 pkgs/by-name/we/webcord/package.nix                         | 1 -
 pkgs/games/chessx/default.nix                               | 2 +-
 pkgs/games/cutechess/default.nix                            | 2 +-
 pkgs/tools/archivers/7zz/default.nix                        | 2 +-
 pkgs/tools/graphics/grim/default.nix                        | 2 +-
 pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix            | 2 +-
 pkgs/tools/misc/asciinema/default.nix                       | 2 +-
 40 files changed, 31 insertions(+), 45 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 41f9005cbc97..6cc7c91d448c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5793,12 +5793,6 @@
     githubId = 8146736;
     name = "Florentin Eckl";
   };
-  eclairevoyant = {
-    email = "contactmeongithubinstead@proton.me";
-    github = "eclairevoyant";
-    githubId = 848000;
-    name = "éclairevoyant";
-  };
   edanaher = {
     email = "nixos@edanaher.net";
     github = "edanaher";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index f88125e56ccc..39c548efd91b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -942,7 +942,6 @@ with lib.maintainers;
   steam = {
     members = [
       atemu
-      eclairevoyant
       k900
       mkg20001
     ];
diff --git a/nixos/tests/swayfx.nix b/nixos/tests/swayfx.nix
index 77844ec80ae1..fe1caf8fffa8 100644
--- a/nixos/tests/swayfx.nix
+++ b/nixos/tests/swayfx.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix (
   {
     name = "swayfx";
     meta = {
-      maintainers = with lib.maintainers; [ eclairevoyant ];
+      maintainers = with lib.maintainers; [ ];
     };
 
     # testScriptWithTypes:49: error: Cannot call function of unknown type
diff --git a/pkgs/applications/misc/openbangla-keyboard/default.nix b/pkgs/applications/misc/openbangla-keyboard/default.nix
index da1f2dc629d2..a727bdac62ba 100644
--- a/pkgs/applications/misc/openbangla-keyboard/default.nix
+++ b/pkgs/applications/misc/openbangla-keyboard/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     mainProgram = "openbangla-gui";
     homepage = "https://openbangla.github.io/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ eclairevoyant hqurve ];
+    maintainers = with lib.maintainers; [ hqurve ];
     platforms = lib.platforms.linux;
     # never built on aarch64-linux since first introduction in nixpkgs
     broken = stdenv.isLinux && stdenv.isAarch64;
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 12ce2374eb6a..41a21e8f49ed 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -146,7 +146,7 @@ rec {
         + lib.removePrefix "Redshift" redshift.meta.longDescription;
       homepage = "https://gitlab.com/chinstrap/gammastep";
       mainProgram = "gammastep";
-      maintainers = (with lib.maintainers; [ eclairevoyant primeos ]) ++ redshift.meta.maintainers;
+      maintainers = (with lib.maintainers; [ primeos ]) ++ redshift.meta.maintainers;
     };
   };
 }
diff --git a/pkgs/applications/misc/sunwait/default.nix b/pkgs/applications/misc/sunwait/default.nix
index f824011f1b86..2f369c1eb9ce 100644
--- a/pkgs/applications/misc/sunwait/default.nix
+++ b/pkgs/applications/misc/sunwait/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Calculates sunrise or sunset times with civil, nautical, astronomical and custom twilights";
     homepage = "https://github.com/risacher/sunwait";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "sunwait";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/applications/networking/dropbox/cli.nix b/pkgs/applications/networking/dropbox/cli.nix
index f66f0262242b..10e133ac4cab 100644
--- a/pkgs/applications/networking/dropbox/cli.nix
+++ b/pkgs/applications/networking/dropbox/cli.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation {
     description = "Command line client for the dropbox daemon";
     license = lib.licenses.gpl3Plus;
     mainProgram = "dropbox";
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     # NOTE: Dropbox itself only works on linux, so this is ok.
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 3026fd84e9f4..87bd8fce2e49 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -82,7 +82,7 @@ buildFHSEnv {
     description = "Online stored folders (daemon version)";
     homepage    = "http://www.dropbox.com/";
     license     = licenses.unfree;
-    maintainers = with maintainers; [ eclairevoyant ttuegel ];
+    maintainers = with maintainers; [ ttuegel ];
     platforms   = [ "i686-linux" "x86_64-linux" ];
     mainProgram = "dropbox";
   };
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index 2b60e2ae6b84..49df94819656 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -264,7 +264,6 @@ stdenv.mkDerivation rec {
       lib.licenses.free
     ];
     maintainers = with lib.maintainers; [
-      eclairevoyant
       mic92
       equirosa
       urandom
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 204f0e1311fa..cff0c5560e24 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -201,7 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
       video content, efficiently
     '';
     homepage = "https://obsproject.com";
-    maintainers = with maintainers; [ eclairevoyant jb55 materus fpletz ];
+    maintainers = with maintainers; [ jb55 materus fpletz ];
     license = with licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
     mainProgram = "obs";
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 9394e2708d89..a7e19dec98a1 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -179,7 +179,7 @@ stdenv.mkDerivation {
     description = "Darktable fork minus the bloat plus some design vision";
     homepage = "https://ansel.photos/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "ansel";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 66ad50e47dfe..624beb87fe33 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage rec {
     description = "Wayland-native, highly customizable runner";
     homepage = "https://github.com/kirottu/anyrun";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ eclairevoyant NotAShelf ];
+    maintainers = with lib.maintainers; [ NotAShelf ];
     mainProgram = "anyrun";
   };
 }
diff --git a/pkgs/by-name/ch/chrysalis/package.nix b/pkgs/by-name/ch/chrysalis/package.nix
index 96383fdd6667..7d2e25026722 100644
--- a/pkgs/by-name/ch/chrysalis/package.nix
+++ b/pkgs/by-name/ch/chrysalis/package.nix
@@ -45,7 +45,6 @@ appimageTools.wrapType2 {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       aw
-      eclairevoyant
       nshalman
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/co/connman/package.nix b/pkgs/by-name/co/connman/package.nix
index 238e84c09169..b7906fd72c6c 100644
--- a/pkgs/by-name/co/connman/package.nix
+++ b/pkgs/by-name/co/connman/package.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git.kernel.org/pub/scm/network/connman/connman.git/about/";
     license = lib.licenses.gpl2Only;
     mainProgram = "connmanctl";
-    maintainers = with lib.maintainers; [ eclairevoyant AndersonTorres ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/co/converseen/package.nix b/pkgs/by-name/co/converseen/package.nix
index 8250d0edb591..61d5e5133731 100644
--- a/pkgs/by-name/co/converseen/package.nix
+++ b/pkgs/by-name/co/converseen/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://converseen.fasterland.net/";
     changelog = "https://github.com/Faster3ck/Converseen/blob/${finalAttrs.src.rev}/CHANGELOG";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "converseen";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/di/discordchatexporter-cli/package.nix b/pkgs/by-name/di/discordchatexporter-cli/package.nix
index 157571269688..68722d2c6142 100644
--- a/pkgs/by-name/di/discordchatexporter-cli/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-cli/package.nix
@@ -39,7 +39,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/Tyrrrz/DiscordChatExporter";
     license = licenses.gpl3Plus;
     changelog = "https://github.com/Tyrrrz/DiscordChatExporter/blob/${version}/Changelog.md";
-    maintainers = with maintainers; [ eclairevoyant ];
+    maintainers = with maintainers; [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "discordchatexporter-cli";
   };
diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
index f3cc565cab42..1c3ba7798c1f 100644
--- a/pkgs/by-name/ew/eww/package.nix
+++ b/pkgs/by-name/ew/eww/package.nix
@@ -67,7 +67,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       coffeeispower
-      eclairevoyant
       figsoda
       lom
       w-lfchen
diff --git a/pkgs/by-name/fi/fireplace/package.nix b/pkgs/by-name/fi/fireplace/package.nix
index 16040a18d56d..f7791438ec55 100644
--- a/pkgs/by-name/fi/fireplace/package.nix
+++ b/pkgs/by-name/fi/fireplace/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       multivac61
-      eclairevoyant
     ];
     mainProgram = "fireplace";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fn/fnott/package.nix b/pkgs/by-name/fn/fnott/package.nix
index c41f0ff96f7e..e0069e18c8f0 100644
--- a/pkgs/by-name/fn/fnott/package.nix
+++ b/pkgs/by-name/fn/fnott/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit zlib ];
     maintainers = with lib.maintainers; [
       jmbaur
-      eclairevoyant
     ];
     mainProgram = "fnott";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
index 34dd5dae26b8..12ba112d04a9 100644
--- a/pkgs/by-name/ge/geist-font/package.nix
+++ b/pkgs/by-name/ge/geist-font/package.nix
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Font family created by Vercel in collaboration with Basement Studio";
     homepage = "https://vercel.com/font";
     license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ eclairevoyant x0ba ];
+    maintainers = with lib.maintainers; [ x0ba ];
     platforms = lib.platforms.all;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
   };
diff --git a/pkgs/by-name/ha/hayabusa/package.nix b/pkgs/by-name/ha/hayabusa/package.nix
index ed7487766bba..4c30a16cd468 100644
--- a/pkgs/by-name/ha/hayabusa/package.nix
+++ b/pkgs/by-name/ha/hayabusa/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage {
     description = "Swift rust fetch program";
     homepage = "https://github.com/notarin/hayabusa";
     license = lib.licenses.cc-by-nc-nd-40;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "hayabusa";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index 29a17a3bc46a..80c0875fa69c 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -27,7 +27,7 @@ appimageTools.wrapType2 {
     description = "Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
     homepage = "https://librewolf.net";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "librewolf";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
index f0107ff16bf8..ab8757708ac6 100644
--- a/pkgs/by-name/no/nomnatong/package.nix
+++ b/pkgs/by-name/no/nomnatong/package.nix
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "http://nomfoundation.org/nom-tools/Nom-Font";
     description = "Hán-Nôm Coded Character Set and Nom Na Tong Regular Reference Font";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index f493f6ec3dab..82508c4df5d3 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     homepage = "https://photoqt.org/previewqt";
     changelog = "https://gitlab.com/lspies/previewqt/-/blob/v${version}/CHANGELOG";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "previewqt";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ri/rippkgs/package.nix b/pkgs/by-name/ri/rippkgs/package.nix
index 96763f000bde..ae64a4d93bee 100644
--- a/pkgs/by-name/ri/rippkgs/package.nix
+++ b/pkgs/by-name/ri/rippkgs/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
     description = "CLI for indexing and searching packages in Nix expressions";
     homepage = "https://github.com/replit/rippkgs";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eclairevoyant cdmistman ];
+    maintainers = with lib.maintainers; [ cdmistman ];
     mainProgram = "rippkgs";
   };
 }
diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
index 83818dae8bdc..5e61e524e4fa 100644
--- a/pkgs/by-name/sa/salut/package.nix
+++ b/pkgs/by-name/sa/salut/package.nix
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage rec {
     description = "Sleek notification daemon for Wayland";
     homepage = "https://gitlab.com/snakedye/salut/-/wikis/Home";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "salut";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
index 3d688dfeece4..d3704f1434ff 100644
--- a/pkgs/by-name/sc/scenefx/package.nix
+++ b/pkgs/by-name/sc/scenefx/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Drop-in replacement for the wlroots scene API that allows wayland compositors to render surfaces with eye-candy effects";
     homepage = "https://github.com/wlrfx/scenefx";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "scenefx";
     pkgConfigModules = [ "scenefx" ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/so/sov/package.nix b/pkgs/by-name/so/sov/package.nix
index abb204ed8fa7..fcc4e3a2da73 100644
--- a/pkgs/by-name/so/sov/package.nix
+++ b/pkgs/by-name/so/sov/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/milgra/sov";
     license = lib.licenses.gpl3Only;
     mainProgram = "sov";
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ss/sshesame/package.nix b/pkgs/by-name/ss/sshesame/package.nix
index 4a8baeb05cc8..be087a9a62dc 100644
--- a/pkgs/by-name/ss/sshesame/package.nix
+++ b/pkgs/by-name/ss/sshesame/package.nix
@@ -33,7 +33,7 @@ buildGoModule rec {
     '';
     homepage = "https://github.com/jaksi/sshesame";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "sshesame";
   };
 }
diff --git a/pkgs/by-name/su/sunpaper/package.nix b/pkgs/by-name/su/sunpaper/package.nix
index 8aa569922bf9..fa9917a2d2af 100644
--- a/pkgs/by-name/su/sunpaper/package.nix
+++ b/pkgs/by-name/su/sunpaper/package.nix
@@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/hexive/sunpaper";
     license = lib.licenses.asl20;
     mainProgram = "sunpaper";
-    maintainers = with lib.maintainers; [ eclairevoyant jevy ];
+    maintainers = with lib.maintainers; [ jevy ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/sw/sway-easyfocus/package.nix b/pkgs/by-name/sw/sway-easyfocus/package.nix
index bc19c7ebd01d..3d3b73f7c93f 100644
--- a/pkgs/by-name/sw/sway-easyfocus/package.nix
+++ b/pkgs/by-name/sw/sway-easyfocus/package.nix
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     description = "Tool to help efficiently focus windows in Sway, inspired by i3-easyfocus";
     homepage = "https://github.com/edzdez/sway-easyfocus";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "sway-easyfocus";
   };
 }
diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 1edc6d3d4cb9..bdd11a3d7763 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -137,7 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/WillPower3309/swayfx/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      eclairevoyant
       ricarch97
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sw/swipe-guess/package.nix b/pkgs/by-name/sw/swipe-guess/package.nix
index 2f6d5f8fe9a5..881dd9718a6f 100644
--- a/pkgs/by-name/sw/swipe-guess/package.nix
+++ b/pkgs/by-name/sw/swipe-guess/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     homepage = "https://git.sr.ht/~earboxer/swipeGuess/";
     license = lib.licenses.agpl3Only;
     mainProgram = "swipeGuess";
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index 0c147beaa7b1..ff3256cbf89a 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -85,7 +85,6 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     mainProgram = "webcord";
     maintainers = with lib.maintainers; [
-      eclairevoyant
       huantian
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/games/chessx/default.nix b/pkgs/games/chessx/default.nix
index b49fb2c89473..527188019e73 100644
--- a/pkgs/games/chessx/default.nix
+++ b/pkgs/games/chessx/default.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://chessx.sourceforge.io/";
     description = "Browse and analyse chess games";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ eclairevoyant luispedro ];
+    maintainers = with maintainers; [ luispedro ];
     platforms = platforms.linux;
     mainProgram = "chessx";
   };
diff --git a/pkgs/games/cutechess/default.nix b/pkgs/games/cutechess/default.nix
index 5e374afa1bca..6c473857ba75 100644
--- a/pkgs/games/cutechess/default.nix
+++ b/pkgs/games/cutechess/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GUI, CLI, and library for playing chess";
     homepage = "https://cutechess.com/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ eclairevoyant ];
+    maintainers = with maintainers; [ ];
     platforms = with platforms; (linux ++ windows);
     mainProgram = "cutechess";
   };
diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
index 3e8a2e628578..74746fa5f1f3 100644
--- a/pkgs/tools/archivers/7zz/default.nix
+++ b/pkgs/tools/archivers/7zz/default.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
       # the unRAR compression code is disabled by default
       lib.optionals enableUnfree [ unfree ];
-    maintainers = with lib.maintainers; [ anna328p eclairevoyant jk peterhoeg ];
+    maintainers = with lib.maintainers; [ anna328p jk peterhoeg ];
     platforms = with lib.platforms; unix ++ windows;
     mainProgram = "7zz";
   };
diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
index 0d2a5eb4ac7e..caea55766d1f 100644
--- a/pkgs/tools/graphics/grim/default.nix
+++ b/pkgs/tools/graphics/grim/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/emersion/grim";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ eclairevoyant ];
+    maintainers = with maintainers; [ ];
     mainProgram = "grim";
   };
 }
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
index 4219275fab4f..b6a9253148c4 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Vietnamese input method engine support for Fcitx";
     homepage = "https://github.com/fcitx/fcitx5-bamboo";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
index 08d130513cd9..f84c93eb3faa 100644
--- a/pkgs/tools/misc/asciinema/default.nix
+++ b/pkgs/tools/misc/asciinema/default.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
     description = "Terminal session recorder and the best companion of asciinema.org";
     homepage = "https://asciinema.org/";
     license = with lib.licenses; [ gpl3Plus ];
-    maintainers = with lib.maintainers; [ eclairevoyant ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
     mainProgram = "asciinema";
   };
