From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 93/93] libretro: add 0-prefix before version
Date: Tue, 19 Nov 2024 11:23:51 +0000
Message-ID: <357228.patch.ef3c223fdbec@nixpkgs.nixlore.dev>
In-Reply-To: <357228@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228/commits/ef3c223fdbecd488a30fe9f28d5f5067d5fb8e4f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-pce.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-psx.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix   | 2 +-
 .../applications/emulators/retroarch/cores/beetle-supafaust.nix | 2 +-
 .../emulators/retroarch/cores/beetle-supergrafx.nix             | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-vb.nix       | 2 +-
 pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix    | 2 +-
 pkgs/applications/emulators/retroarch/cores/blastem.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/bluemsx.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/bsnes-mercury.nix   | 2 +-
 pkgs/applications/emulators/retroarch/cores/bsnes.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/citra.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/desmume.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/desmume2015.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/dolphin.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/dosbox.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/eightyone.nix       | 2 +-
 pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/fbneo.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/fceumm.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/flycast.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/fmsx.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/freeintv.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/fuse.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/gambatte.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix | 2 +-
 pkgs/applications/emulators/retroarch/cores/gpsp.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/gw.nix              | 2 +-
 pkgs/applications/emulators/retroarch/cores/handy.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/hatari.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame2000.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix   | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame2003.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame2010.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame2015.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/mame2016.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/melonds.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/mesen-s.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/mesen.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/meteor.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/mgba.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/mrboom.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/mupen64plus.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/neocd.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/nestopia.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/np2kai.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/nxengine.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/o2em.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/opera.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/parallel-n64.nix    | 2 +-
 pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix    | 2 +-
 pkgs/applications/emulators/retroarch/cores/pcsx2.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/picodrive.nix       | 2 +-
 pkgs/applications/emulators/retroarch/cores/play.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/ppsspp.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/prboom.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/prosystem.nix       | 2 +-
 pkgs/applications/emulators/retroarch/cores/puae.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/quicknes.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/same_cdi.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/sameboy.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/scummvm.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/snes9x.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/snes9x2002.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/snes9x2005.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/snes9x2010.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/stella.nix          | 2 +-
 pkgs/applications/emulators/retroarch/cores/stella2014.nix      | 2 +-
 pkgs/applications/emulators/retroarch/cores/swanstation.nix     | 2 +-
 pkgs/applications/emulators/retroarch/cores/tgbdual.nix         | 2 +-
 pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix    | 2 +-
 pkgs/applications/emulators/retroarch/cores/tic80.nix           | 2 +-
 .../emulators/retroarch/cores/twenty-fortyeight.nix             | 2 +-
 pkgs/applications/emulators/retroarch/cores/vba-m.nix           | 2 +-
 pkgs/applications/emulators/retroarch/cores/vba-next.nix        | 2 +-
 pkgs/applications/emulators/retroarch/cores/vecx.nix            | 2 +-
 pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix   | 2 +-
 pkgs/applications/emulators/retroarch/cores/yabause.nix         | 2 +-
 86 files changed, 86 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix
index 502d8c5df34f..dcc3a00d1d2a 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-lynx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-lynx";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix b/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix
index 6c86135282ad..567d7332466b 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-ngp.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-ngp";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix b/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix
index 1af81b8c3c27..f3c9551a9cc0 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-pce-fast.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "unstable-2024-11-15";
+  version = "0-unstable-2024-11-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix b/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix
index 934ff1e0ba0d..346ebc6cb3b6 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-pce.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce";
-  version = "unstable-2024-11-15";
+  version = "0-unstable-2024-11-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix
index d53405fb3cb2..047a25cd2afa 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-pcfx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-pcfx";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix
index 2c76381d3bb4..aebe33c49013 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-psx.nix
@@ -8,7 +8,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-psx" + lib.optionalString withHw "-hw";
-  version = "unstable-2024-11-15";
+  version = "0-unstable-2024-11-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix b/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix
index 196453f1a171..e648472b14ff 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-saturn.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix b/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix
index 6f3f9537a00f..3f8d18fec719 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-supafaust.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-supafaust";
-  version = "unstable-2024-10-01";
+  version = "0-unstable-2024-10-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix b/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix
index 8737d5a824b2..3f0597c4f6ca 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-supergrafx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-supergrafx";
-  version = "unstable-2024-11-15";
+  version = "0-unstable-2024-11-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix b/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix
index 1262b40854c7..e6af3a42ae21 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-vb.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-vb";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix b/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix
index 14a856a54220..39b2afda52e9 100644
--- a/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix
+++ b/pkgs/applications/emulators/retroarch/cores/beetle-wswan.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mednafen-wswan";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/blastem.nix b/pkgs/applications/emulators/retroarch/cores/blastem.nix
index 395d568540ac..cdcba56c6a98 100644
--- a/pkgs/applications/emulators/retroarch/cores/blastem.nix
+++ b/pkgs/applications/emulators/retroarch/cores/blastem.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "blastem";
-  version = "unstable-2022-07-26";
+  version = "0-unstable-2022-07-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/bluemsx.nix b/pkgs/applications/emulators/retroarch/cores/bluemsx.nix
index f3be7a2d1ca5..1f352cf6356b 100644
--- a/pkgs/applications/emulators/retroarch/cores/bluemsx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/bluemsx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "bluemsx";
-  version = "unstable-2024-10-22";
+  version = "0-unstable-2024-10-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix b/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix
index 33cef08d93bf..5353a8ef49b5 100644
--- a/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix
+++ b/pkgs/applications/emulators/retroarch/cores/bsnes-hd.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "bsnes-hd-beta";
-  version = "unstable-2023-04-26";
+  version = "0-unstable-2023-04-26";
 
   src = fetchFromGitHub {
     owner = "DerKoun";
diff --git a/pkgs/applications/emulators/retroarch/cores/bsnes-mercury.nix b/pkgs/applications/emulators/retroarch/cores/bsnes-mercury.nix
index f86a355a7c69..edb377829e11 100644
--- a/pkgs/applications/emulators/retroarch/cores/bsnes-mercury.nix
+++ b/pkgs/applications/emulators/retroarch/cores/bsnes-mercury.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "bsnes-mercury-${withProfile}";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/bsnes.nix b/pkgs/applications/emulators/retroarch/cores/bsnes.nix
index 533aaa0763f9..0e31a09943da 100644
--- a/pkgs/applications/emulators/retroarch/cores/bsnes.nix
+++ b/pkgs/applications/emulators/retroarch/cores/bsnes.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "bsnes";
-  version = "unstable-2024-09-06";
+  version = "0-unstable-2024-09-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/citra.nix b/pkgs/applications/emulators/retroarch/cores/citra.nix
index 1a826fed9eaa..1739d978d4d0 100644
--- a/pkgs/applications/emulators/retroarch/cores/citra.nix
+++ b/pkgs/applications/emulators/retroarch/cores/citra.nix
@@ -11,7 +11,7 @@
 }:
 mkLibretroCore rec {
   core = "citra";
-  version = "unstable-2024-04-01";
+  version = "0-unstable-2024-04-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/desmume.nix b/pkgs/applications/emulators/retroarch/cores/desmume.nix
index 5236a4bddc1f..bd03cb5bf341 100644
--- a/pkgs/applications/emulators/retroarch/cores/desmume.nix
+++ b/pkgs/applications/emulators/retroarch/cores/desmume.nix
@@ -10,7 +10,7 @@
 }:
 mkLibretroCore {
   core = "desmume";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/desmume2015.nix b/pkgs/applications/emulators/retroarch/cores/desmume2015.nix
index af9f8870d846..6b654234aee6 100644
--- a/pkgs/applications/emulators/retroarch/cores/desmume2015.nix
+++ b/pkgs/applications/emulators/retroarch/cores/desmume2015.nix
@@ -10,7 +10,7 @@
 }:
 mkLibretroCore {
   core = "desmume2015";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/dolphin.nix b/pkgs/applications/emulators/retroarch/cores/dolphin.nix
index f73ecff6c673..b645617b4696 100644
--- a/pkgs/applications/emulators/retroarch/cores/dolphin.nix
+++ b/pkgs/applications/emulators/retroarch/cores/dolphin.nix
@@ -17,7 +17,7 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "unstable-2024-04-19";
+  version = "0-unstable-2024-04-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix b/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix
index 152ad2e280af..da24544b5f17 100644
--- a/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix
+++ b/pkgs/applications/emulators/retroarch/cores/dosbox-pure.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "unstable-2024-09-28";
+  version = "0-unstable-2024-09-28";
 
   src = fetchFromGitHub {
     owner = "schellingb";
diff --git a/pkgs/applications/emulators/retroarch/cores/dosbox.nix b/pkgs/applications/emulators/retroarch/cores/dosbox.nix
index 50eb9ab55e9f..3dfc236eb0c5 100644
--- a/pkgs/applications/emulators/retroarch/cores/dosbox.nix
+++ b/pkgs/applications/emulators/retroarch/cores/dosbox.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "dosbox";
-  version = "unstable-2022-07-18";
+  version = "0-unstable-2022-07-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/eightyone.nix b/pkgs/applications/emulators/retroarch/cores/eightyone.nix
index e17e03605ec7..88f0fa5822df 100644
--- a/pkgs/applications/emulators/retroarch/cores/eightyone.nix
+++ b/pkgs/applications/emulators/retroarch/cores/eightyone.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "81";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix b/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix
index 17d8e1fe2e07..febf6f7935a8 100644
--- a/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix
+++ b/pkgs/applications/emulators/retroarch/cores/fbalpha2012.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "fbalpha2012";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/fbneo.nix b/pkgs/applications/emulators/retroarch/cores/fbneo.nix
index 486d44da6fb3..238d96778a98 100644
--- a/pkgs/applications/emulators/retroarch/cores/fbneo.nix
+++ b/pkgs/applications/emulators/retroarch/cores/fbneo.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "unstable-2024-10-03";
+  version = "0-unstable-2024-10-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/fceumm.nix b/pkgs/applications/emulators/retroarch/cores/fceumm.nix
index e8ada8587cbf..93c6956d18b1 100644
--- a/pkgs/applications/emulators/retroarch/cores/fceumm.nix
+++ b/pkgs/applications/emulators/retroarch/cores/fceumm.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "fceumm";
-  version = "unstable-2024-09-23";
+  version = "0-unstable-2024-09-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/flycast.nix b/pkgs/applications/emulators/retroarch/cores/flycast.nix
index 43982c818d2d..77abcb4eaded 100644
--- a/pkgs/applications/emulators/retroarch/cores/flycast.nix
+++ b/pkgs/applications/emulators/retroarch/cores/flycast.nix
@@ -8,7 +8,7 @@
 }:
 mkLibretroCore {
   core = "flycast";
-  version = "unstable-2024-10-05";
+  version = "0-unstable-2024-10-05";
 
   src = fetchFromGitHub {
     owner = "flyinghead";
diff --git a/pkgs/applications/emulators/retroarch/cores/fmsx.nix b/pkgs/applications/emulators/retroarch/cores/fmsx.nix
index e888ef1e0693..ca320c9df653 100644
--- a/pkgs/applications/emulators/retroarch/cores/fmsx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/fmsx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "fmsx";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/freeintv.nix b/pkgs/applications/emulators/retroarch/cores/freeintv.nix
index a99be9271590..e5486b6a1d03 100644
--- a/pkgs/applications/emulators/retroarch/cores/freeintv.nix
+++ b/pkgs/applications/emulators/retroarch/cores/freeintv.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "freeintv";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/fuse.nix b/pkgs/applications/emulators/retroarch/cores/fuse.nix
index 1bfd08e81fb0..a4e954ac109f 100644
--- a/pkgs/applications/emulators/retroarch/cores/fuse.nix
+++ b/pkgs/applications/emulators/retroarch/cores/fuse.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "fuse";
-  version = "unstable-2024-09-20";
+  version = "0-unstable-2024-09-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/gambatte.nix b/pkgs/applications/emulators/retroarch/cores/gambatte.nix
index d256b0d5ffaa..90840af74960 100644
--- a/pkgs/applications/emulators/retroarch/cores/gambatte.nix
+++ b/pkgs/applications/emulators/retroarch/cores/gambatte.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "unstable-2024-10-04";
+  version = "0-unstable-2024-10-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix b/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix
index 7754df92f19a..caf2d667ba95 100644
--- a/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/genesis-plus-gx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "unstable-2024-09-18";
+  version = "0-unstable-2024-09-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/gpsp.nix b/pkgs/applications/emulators/retroarch/cores/gpsp.nix
index e51e86e31be9..cd4c55e916c6 100644
--- a/pkgs/applications/emulators/retroarch/cores/gpsp.nix
+++ b/pkgs/applications/emulators/retroarch/cores/gpsp.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "gpsp";
-  version = "unstable-2024-09-18";
+  version = "0-unstable-2024-09-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/gw.nix b/pkgs/applications/emulators/retroarch/cores/gw.nix
index a13eef2799f5..274bb2dfced4 100644
--- a/pkgs/applications/emulators/retroarch/cores/gw.nix
+++ b/pkgs/applications/emulators/retroarch/cores/gw.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "gw";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/handy.nix b/pkgs/applications/emulators/retroarch/cores/handy.nix
index 9dd5c58f9fcc..fe046d5eaf38 100644
--- a/pkgs/applications/emulators/retroarch/cores/handy.nix
+++ b/pkgs/applications/emulators/retroarch/cores/handy.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "handy";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/hatari.nix b/pkgs/applications/emulators/retroarch/cores/hatari.nix
index e1ded94dc175..0daef12b19dd 100644
--- a/pkgs/applications/emulators/retroarch/cores/hatari.nix
+++ b/pkgs/applications/emulators/retroarch/cores/hatari.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame.nix b/pkgs/applications/emulators/retroarch/cores/mame.nix
index 20a8f8dd5cee..85b034aa599a 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame.nix
@@ -9,7 +9,7 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "unstable-2024-11-01";
+  version = "0-unstable-2024-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2000.nix b/pkgs/applications/emulators/retroarch/cores/mame2000.nix
index f9ece98f68f5..fd3448e8cb37 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2000.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2000.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "mame2000";
-  version = "unstable-2024-11-01";
+  version = "0-unstable-2024-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix b/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix
index 048211d985c3..d895438cef5e 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2003-plus.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "unstable-2024-11-01";
+  version = "0-unstable-2024-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2003.nix b/pkgs/applications/emulators/retroarch/cores/mame2003.nix
index 96786a4c1a0e..47b83ea80c5c 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2003.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2003.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mame2003";
-  version = "unstable-2024-11-01";
+  version = "0-unstable-2024-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2010.nix b/pkgs/applications/emulators/retroarch/cores/mame2010.nix
index 529c79b7d9be..52fa54a76408 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2010.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2010.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "mame2010";
-  version = "unstable-2024-10-23";
+  version = "0-unstable-2024-10-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2015.nix b/pkgs/applications/emulators/retroarch/cores/mame2015.nix
index 797c7f80e0a3..8096a99a089d 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2015.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2015.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "mame2015";
-  version = "unstable-2023-11-01";
+  version = "0-unstable-2023-11-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mame2016.nix b/pkgs/applications/emulators/retroarch/cores/mame2016.nix
index a98b98a7ace0..31e929b7089a 100644
--- a/pkgs/applications/emulators/retroarch/cores/mame2016.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mame2016.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "mame2016";
-  version = "unstable-2024-04-06";
+  version = "0-unstable-2024-04-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/melonds.nix b/pkgs/applications/emulators/retroarch/cores/melonds.nix
index a7adaf2fbb3b..59e0676a5594 100644
--- a/pkgs/applications/emulators/retroarch/cores/melonds.nix
+++ b/pkgs/applications/emulators/retroarch/cores/melonds.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "melonds";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mesen-s.nix b/pkgs/applications/emulators/retroarch/cores/mesen-s.nix
index 5c4ad5996e58..ea349e193621 100644
--- a/pkgs/applications/emulators/retroarch/cores/mesen-s.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mesen-s.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mesen-s";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mesen.nix b/pkgs/applications/emulators/retroarch/cores/mesen.nix
index 8f75096ff72c..3c6c9bb9399e 100644
--- a/pkgs/applications/emulators/retroarch/cores/mesen.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mesen.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mesen";
-  version = "unstable-2024-06-09";
+  version = "0-unstable-2024-06-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/meteor.nix b/pkgs/applications/emulators/retroarch/cores/meteor.nix
index c6e656f698af..f1e5b1c55121 100644
--- a/pkgs/applications/emulators/retroarch/cores/meteor.nix
+++ b/pkgs/applications/emulators/retroarch/cores/meteor.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "meteor";
-  version = "unstable-2020-12-28";
+  version = "0-unstable-2020-12-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mgba.nix b/pkgs/applications/emulators/retroarch/cores/mgba.nix
index e2f683345740..02bd1e8b837c 100644
--- a/pkgs/applications/emulators/retroarch/cores/mgba.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mgba.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "unstable-2024-11-12";
+  version = "0-unstable-2024-11-12";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/mrboom.nix b/pkgs/applications/emulators/retroarch/cores/mrboom.nix
index 017c8325df69..dcb6aaecf9ec 100644
--- a/pkgs/applications/emulators/retroarch/cores/mrboom.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mrboom.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore rec {
   core = "mrboom";
-  version = "unstable-2024-07-01";
+  version = "0-unstable-2024-07-01";
 
   src = fetchFromGitHub {
     owner = "Javanaise";
diff --git a/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix b/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix
index 41aff713cba6..bf455e034deb 100644
--- a/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix
+++ b/pkgs/applications/emulators/retroarch/cores/mupen64plus.nix
@@ -11,7 +11,7 @@
 }:
 mkLibretroCore {
   core = "mupen64plus-next";
-  version = "unstable-2024-10-29";
+  version = "0-unstable-2024-10-29";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/neocd.nix b/pkgs/applications/emulators/retroarch/cores/neocd.nix
index 17c74d6ab92f..55fce9c5e269 100644
--- a/pkgs/applications/emulators/retroarch/cores/neocd.nix
+++ b/pkgs/applications/emulators/retroarch/cores/neocd.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "neocd";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/nestopia.nix b/pkgs/applications/emulators/retroarch/cores/nestopia.nix
index 4d881e69b281..0275db2c133e 100644
--- a/pkgs/applications/emulators/retroarch/cores/nestopia.nix
+++ b/pkgs/applications/emulators/retroarch/cores/nestopia.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "unstable-2024-10-17";
+  version = "0-unstable-2024-10-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/np2kai.nix b/pkgs/applications/emulators/retroarch/cores/np2kai.nix
index f840b04327cf..2ca6b2fba9c6 100644
--- a/pkgs/applications/emulators/retroarch/cores/np2kai.nix
+++ b/pkgs/applications/emulators/retroarch/cores/np2kai.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore rec {
   core = "np2kai";
-  version = "unstable-2024-11-03";
+  version = "0-unstable-2024-11-03";
 
   src = fetchFromGitHub {
     owner = "AZO234";
diff --git a/pkgs/applications/emulators/retroarch/cores/nxengine.nix b/pkgs/applications/emulators/retroarch/cores/nxengine.nix
index 6754dd7a3926..c9712892daab 100644
--- a/pkgs/applications/emulators/retroarch/cores/nxengine.nix
+++ b/pkgs/applications/emulators/retroarch/cores/nxengine.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "nxengine";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/o2em.nix b/pkgs/applications/emulators/retroarch/cores/o2em.nix
index 504deb49a268..e5deb54ea7dd 100644
--- a/pkgs/applications/emulators/retroarch/cores/o2em.nix
+++ b/pkgs/applications/emulators/retroarch/cores/o2em.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "o2em";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/opera.nix b/pkgs/applications/emulators/retroarch/cores/opera.nix
index 90e273c6d2b3..5b3c12b73f52 100644
--- a/pkgs/applications/emulators/retroarch/cores/opera.nix
+++ b/pkgs/applications/emulators/retroarch/cores/opera.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "unstable-2024-10-17";
+  version = "0-unstable-2024-10-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/parallel-n64.nix b/pkgs/applications/emulators/retroarch/cores/parallel-n64.nix
index f6ba71d47c63..48ae3d922650 100644
--- a/pkgs/applications/emulators/retroarch/cores/parallel-n64.nix
+++ b/pkgs/applications/emulators/retroarch/cores/parallel-n64.nix
@@ -9,7 +9,7 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix b/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix
index 92405ee175b9..d96f80d1ceb0 100644
--- a/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix
+++ b/pkgs/applications/emulators/retroarch/cores/pcsx-rearmed.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "pcsx-rearmed";
-  version = "unstable-2024-11-17";
+  version = "0-unstable-2024-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/pcsx2.nix b/pkgs/applications/emulators/retroarch/cores/pcsx2.nix
index d24311b4df62..09a80f4dbe86 100644
--- a/pkgs/applications/emulators/retroarch/cores/pcsx2.nix
+++ b/pkgs/applications/emulators/retroarch/cores/pcsx2.nix
@@ -17,7 +17,7 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "unstable-2023-01-30";
+  version = "0-unstable-2023-01-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/picodrive.nix b/pkgs/applications/emulators/retroarch/cores/picodrive.nix
index 6c5b6e093fe0..7d3b3065e661 100644
--- a/pkgs/applications/emulators/retroarch/cores/picodrive.nix
+++ b/pkgs/applications/emulators/retroarch/cores/picodrive.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "unstable-2024-10-19";
+  version = "0-unstable-2024-10-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/play.nix b/pkgs/applications/emulators/retroarch/cores/play.nix
index 12b3ac2d6ba6..f87380b7e62d 100644
--- a/pkgs/applications/emulators/retroarch/cores/play.nix
+++ b/pkgs/applications/emulators/retroarch/cores/play.nix
@@ -14,7 +14,7 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "unstable-2024-10-19";
+  version = "0-unstable-2024-10-19";
 
   src = fetchFromGitHub {
     owner = "jpd002";
diff --git a/pkgs/applications/emulators/retroarch/cores/ppsspp.nix b/pkgs/applications/emulators/retroarch/cores/ppsspp.nix
index 78db8a8db409..7339294e0767 100644
--- a/pkgs/applications/emulators/retroarch/cores/ppsspp.nix
+++ b/pkgs/applications/emulators/retroarch/cores/ppsspp.nix
@@ -13,7 +13,7 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "unstable-2024-11-15";
+  version = "0-unstable-2024-11-15";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
diff --git a/pkgs/applications/emulators/retroarch/cores/prboom.nix b/pkgs/applications/emulators/retroarch/cores/prboom.nix
index b92d3159d729..64d4e28d286f 100644
--- a/pkgs/applications/emulators/retroarch/cores/prboom.nix
+++ b/pkgs/applications/emulators/retroarch/cores/prboom.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/prosystem.nix b/pkgs/applications/emulators/retroarch/cores/prosystem.nix
index 30aedcb7e346..4e202e6a2bb3 100644
--- a/pkgs/applications/emulators/retroarch/cores/prosystem.nix
+++ b/pkgs/applications/emulators/retroarch/cores/prosystem.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "prosystem";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/puae.nix b/pkgs/applications/emulators/retroarch/cores/puae.nix
index 9fe0184c36e0..07cc1c006023 100644
--- a/pkgs/applications/emulators/retroarch/cores/puae.nix
+++ b/pkgs/applications/emulators/retroarch/cores/puae.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "unstable-2024-10-19";
+  version = "0-unstable-2024-10-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/quicknes.nix b/pkgs/applications/emulators/retroarch/cores/quicknes.nix
index 18edd078af28..365a64725c7a 100644
--- a/pkgs/applications/emulators/retroarch/cores/quicknes.nix
+++ b/pkgs/applications/emulators/retroarch/cores/quicknes.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "quicknes";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/same_cdi.nix b/pkgs/applications/emulators/retroarch/cores/same_cdi.nix
index 365b2c5cefc0..5a9611ac25a9 100644
--- a/pkgs/applications/emulators/retroarch/cores/same_cdi.nix
+++ b/pkgs/applications/emulators/retroarch/cores/same_cdi.nix
@@ -12,7 +12,7 @@
 }:
 mkLibretroCore {
   core = "same_cdi";
-  version = "unstable-2023-02-28";
+  version = "0-unstable-2023-02-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/sameboy.nix b/pkgs/applications/emulators/retroarch/cores/sameboy.nix
index 53ffa7b2fe4b..252976e3f85a 100644
--- a/pkgs/applications/emulators/retroarch/cores/sameboy.nix
+++ b/pkgs/applications/emulators/retroarch/cores/sameboy.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "sameboy";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/scummvm.nix b/pkgs/applications/emulators/retroarch/cores/scummvm.nix
index 6b8cc313913c..6bb0e08778cb 100644
--- a/pkgs/applications/emulators/retroarch/cores/scummvm.nix
+++ b/pkgs/applications/emulators/retroarch/cores/scummvm.nix
@@ -10,7 +10,7 @@
 }:
 mkLibretroCore {
   core = "scummvm";
-  version = "unstable-2022-04-06";
+  version = "0-unstable-2022-04-06";
 
   # This is the old source code before they upstreamed the source code,
   # so now the libretro related code lives in the scummvm/scummvm repository.
diff --git a/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix b/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix
index 3eb69a857811..d0e9569bfc77 100644
--- a/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/smsplus-gx.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "smsplus";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x.nix b/pkgs/applications/emulators/retroarch/cores/snes9x.nix
index dc51fdfc9d3b..9c977d2a4d08 100644
--- a/pkgs/applications/emulators/retroarch/cores/snes9x.nix
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "unstable-2024-10-28";
+  version = "0-unstable-2024-10-28";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix b/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix
index f64f31641b56..1f76c95869d2 100644
--- a/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x2002.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "snes9x2002";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix b/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix
index f823a0fab39a..94e2f2440b18 100644
--- a/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x2005.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "snes9x2005" + lib.optionalString withBlarggAPU "-plus";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix b/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix
index 8b913e7fa4a4..a9e1f27911cd 100644
--- a/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix
+++ b/pkgs/applications/emulators/retroarch/cores/snes9x2010.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore rec {
   core = "snes9x2010";
-  version = "unstable-2024-11-18";
+  version = "0-unstable-2024-11-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/stella.nix b/pkgs/applications/emulators/retroarch/cores/stella.nix
index 891127b278fa..d3028ef6926b 100644
--- a/pkgs/applications/emulators/retroarch/cores/stella.nix
+++ b/pkgs/applications/emulators/retroarch/cores/stella.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "unstable-2024-11-17";
+  version = "0-unstable-2024-11-17";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
diff --git a/pkgs/applications/emulators/retroarch/cores/stella2014.nix b/pkgs/applications/emulators/retroarch/cores/stella2014.nix
index 2baf66a65f7b..467f6f82882b 100644
--- a/pkgs/applications/emulators/retroarch/cores/stella2014.nix
+++ b/pkgs/applications/emulators/retroarch/cores/stella2014.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "stella2014";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/swanstation.nix b/pkgs/applications/emulators/retroarch/cores/swanstation.nix
index aa87dc8178b1..092060008072 100644
--- a/pkgs/applications/emulators/retroarch/cores/swanstation.nix
+++ b/pkgs/applications/emulators/retroarch/cores/swanstation.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "swanstation";
-  version = "unstable-2024-07-24";
+  version = "0-unstable-2024-07-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/tgbdual.nix b/pkgs/applications/emulators/retroarch/cores/tgbdual.nix
index 7297818539c8..5925125cee29 100644
--- a/pkgs/applications/emulators/retroarch/cores/tgbdual.nix
+++ b/pkgs/applications/emulators/retroarch/cores/tgbdual.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "tgbdual";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix b/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix
index 2b8358a59803..ae74646706e2 100644
--- a/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix
+++ b/pkgs/applications/emulators/retroarch/cores/thepowdertoy.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "thepowdertoy";
-  version = "unstable-2024-10-01";
+  version = "0-unstable-2024-10-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/tic80.nix b/pkgs/applications/emulators/retroarch/cores/tic80.nix
index 2e637e9a1e74..8799649b6653 100644
--- a/pkgs/applications/emulators/retroarch/cores/tic80.nix
+++ b/pkgs/applications/emulators/retroarch/cores/tic80.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "tic80";
-  version = "unstable-2024-05-13";
+  version = "0-unstable-2024-05-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix b/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix
index 23d72dfead1b..5c9c39ac3a08 100644
--- a/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix
+++ b/pkgs/applications/emulators/retroarch/cores/twenty-fortyeight.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "2048";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/vba-m.nix b/pkgs/applications/emulators/retroarch/cores/vba-m.nix
index 5b50f4d9a094..04b25cbcedca 100644
--- a/pkgs/applications/emulators/retroarch/cores/vba-m.nix
+++ b/pkgs/applications/emulators/retroarch/cores/vba-m.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "vbam";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/vba-next.nix b/pkgs/applications/emulators/retroarch/cores/vba-next.nix
index 9027d8501565..a0c9ee947e2d 100644
--- a/pkgs/applications/emulators/retroarch/cores/vba-next.nix
+++ b/pkgs/applications/emulators/retroarch/cores/vba-next.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "vba-next";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/vecx.nix b/pkgs/applications/emulators/retroarch/cores/vecx.nix
index 664f01b73849..0b2871528486 100644
--- a/pkgs/applications/emulators/retroarch/cores/vecx.nix
+++ b/pkgs/applications/emulators/retroarch/cores/vecx.nix
@@ -7,7 +7,7 @@
 }:
 mkLibretroCore {
   core = "vecx";
-  version = "unstable-2024-06-28";
+  version = "0-unstable-2024-06-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix b/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix
index c90c4b081002..60b3ac75dd67 100644
--- a/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix
+++ b/pkgs/applications/emulators/retroarch/cores/virtualjaguar.nix
@@ -5,7 +5,7 @@
 }:
 mkLibretroCore {
   core = "virtualjaguar";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
diff --git a/pkgs/applications/emulators/retroarch/cores/yabause.nix b/pkgs/applications/emulators/retroarch/cores/yabause.nix
index dec1fe3e89b9..a825ad01c7ce 100644
--- a/pkgs/applications/emulators/retroarch/cores/yabause.nix
+++ b/pkgs/applications/emulators/retroarch/cores/yabause.nix
@@ -6,7 +6,7 @@
 }:
 mkLibretroCore {
   core = "yabause";
-  version = "unstable-2024-10-21";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
