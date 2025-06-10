From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove primeos from maintainers
Date: Tue, 10 Jun 2025 14:06:35 +0000
Message-ID: <415587.patch.e8427c710c18@nixpkgs.nixlore.dev>
In-Reply-To: <415587@nixpkgs.nixlore.dev>
References: <415587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415587/commits/e8427c710c184afd248c375223f6534c7a822981
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/modules/programs/fuse.nix                               | 2 +-
 nixos/modules/programs/wayland/sway.nix                       | 4 +---
 nixos/modules/programs/wshowkeys.nix                          | 2 +-
 nixos/tests/chromium.nix                                      | 1 -
 nixos/tests/hostname.nix                                      | 1 -
 nixos/tests/signal-desktop.nix                                | 1 -
 nixos/tests/sway.nix                                          | 1 -
 nixos/tests/tinywl.nix                                        | 2 +-
 pkgs/applications/misc/redshift/default.nix                   | 2 +-
 pkgs/applications/networking/newsreaders/quiterss/default.nix | 2 +-
 pkgs/applications/system/glances/default.nix                  | 1 -
 pkgs/applications/version-management/git/default.nix          | 1 -
 pkgs/by-name/am/aml/package.nix                               | 2 +-
 pkgs/by-name/ca/cage/package.nix                              | 2 +-
 pkgs/by-name/da/dav1d/package.nix                             | 2 +-
 pkgs/by-name/dy/dynamips/package.nix                          | 1 -
 pkgs/by-name/fi/fim/package.nix                               | 2 +-
 pkgs/by-name/fs/fscrypt-experimental/package.nix              | 2 +-
 pkgs/by-name/fs/fscryptctl/package.nix                        | 2 +-
 pkgs/by-name/fw/fwknop/package.nix                            | 2 +-
 pkgs/by-name/gn/gn/generic.nix                                | 1 -
 pkgs/by-name/go/goobook/package.nix                           | 2 +-
 pkgs/by-name/in/iniparser/package.nix                         | 2 +-
 pkgs/by-name/ip/iproute2/package.nix                          | 1 -
 pkgs/by-name/is/isync/package.nix                             | 2 +-
 pkgs/by-name/li/libaom/package.nix                            | 1 -
 pkgs/by-name/li/libdrm/package.nix                            | 2 +-
 pkgs/by-name/li/libglvnd/package.nix                          | 2 +-
 pkgs/by-name/li/libmd/package.nix                             | 2 +-
 pkgs/by-name/li/libplacebo/package.nix                        | 2 +-
 pkgs/by-name/li/libplacebo_5/package.nix                      | 2 +-
 pkgs/by-name/li/libxkbcommon_8/package.nix                    | 1 -
 pkgs/by-name/ls/lsb-release/package.nix                       | 2 +-
 pkgs/by-name/mo/monkeysphere/package.nix                      | 2 +-
 pkgs/by-name/pg/pgpdump/package.nix                           | 2 +-
 pkgs/by-name/sc/scdoc/package.nix                             | 4 +---
 pkgs/by-name/si/signing-party/package.nix                     | 2 +-
 pkgs/by-name/ss/sshfs-fuse/common.nix                         | 2 +-
 pkgs/by-name/sw/sway-unwrapped/package.nix                    | 1 -
 pkgs/by-name/sw/swaybg/package.nix                            | 1 -
 pkgs/by-name/sw/swayidle/package.nix                          | 2 +-
 pkgs/by-name/sw/swaylock/package.nix                          | 2 +-
 pkgs/by-name/ub/ubridge/package.nix                           | 1 -
 pkgs/by-name/wa/wayland-utils/package.nix                     | 2 +-
 pkgs/by-name/we/weston/package.nix                            | 1 -
 pkgs/by-name/we/wev/package.nix                               | 2 +-
 pkgs/by-name/wl/wlsunset/package.nix                          | 2 +-
 pkgs/by-name/wo/wob/package.nix                               | 2 +-
 pkgs/by-name/ws/wshowkeys/package.nix                         | 1 -
 pkgs/development/libraries/libliftoff/generic.nix             | 1 -
 pkgs/development/libraries/mesa/common.nix                    | 1 -
 pkgs/development/libraries/wayland/default.nix                | 1 -
 pkgs/development/libraries/wayland/protocols.nix              | 2 +-
 pkgs/development/libraries/wlroots/default.nix                | 1 -
 pkgs/development/python-modules/aiohttp-cors/default.nix      | 2 +-
 pkgs/development/python-modules/keyutils/default.nix          | 2 +-
 pkgs/development/python-modules/raven/default.nix             | 2 +-
 pkgs/development/python-modules/scapy/default.nix             | 1 -
 pkgs/development/tools/selenium/chromedriver/binary.nix       | 2 +-
 pkgs/os-specific/linux/fuse/common.nix                        | 1 -
 pkgs/os-specific/linux/iputils/default.nix                    | 2 +-
 pkgs/tools/misc/android-tools/default.nix                     | 2 +-
 pkgs/tools/security/bundler-audit/default.nix                 | 1 -
 63 files changed, 40 insertions(+), 67 deletions(-)

diff --git a/nixos/modules/programs/fuse.nix b/nixos/modules/programs/fuse.nix
index 1f5de484914b..6d225089f33d 100644
--- a/nixos/modules/programs/fuse.nix
+++ b/nixos/modules/programs/fuse.nix
@@ -4,7 +4,7 @@ let
   cfg = config.programs.fuse;
 in
 {
-  meta.maintainers = with lib.maintainers; [ primeos ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   options.programs.fuse = {
     mountMax = lib.mkOption {
diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 8eaacad1ad68..6acf56c1aa24 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -205,7 +205,5 @@ in
     ]
   );
 
-  meta.maintainers = with lib.maintainers; [
-    primeos
-  ];
+  meta.maintainers = with lib.maintainers; [ ];
 }
diff --git a/nixos/modules/programs/wshowkeys.nix b/nixos/modules/programs/wshowkeys.nix
index 1fef33e04717..573936c291a4 100644
--- a/nixos/modules/programs/wshowkeys.nix
+++ b/nixos/modules/programs/wshowkeys.nix
@@ -27,5 +27,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ primeos ];
+  meta.maintainers = with lib.maintainers; [ ];
 }
diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index f7192ca228d0..6e570acbae70 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -47,7 +47,6 @@ mapAttrs (
       {
         maintainers = with maintainers; [
           aszlig
-          primeos
         ];
       }
       // optionalAttrs (chromiumPkg.meta ? timeout) {
diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 8b01a4fcd08d..9c5917a58692 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -23,7 +23,6 @@ let
       name = "hostname-${fqdn}";
       meta = with pkgs.lib.maintainers; {
         maintainers = [
-          primeos
           blitz
         ];
       };
diff --git a/nixos/tests/signal-desktop.nix b/nixos/tests/signal-desktop.nix
index eb9f7b4f5b58..398f8603308c 100644
--- a/nixos/tests/signal-desktop.nix
+++ b/nixos/tests/signal-desktop.nix
@@ -15,7 +15,6 @@ in
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       flokli
-      primeos
     ];
   };
 
diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index b8634cf482b6..92d99e6a37be 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -3,7 +3,6 @@
   name = "sway";
   meta = {
     maintainers = with lib.maintainers; [
-      primeos
       synthetica
     ];
   };
diff --git a/nixos/tests/tinywl.nix b/nixos/tests/tinywl.nix
index aa0df6b6b1df..91813739e710 100644
--- a/nixos/tests/tinywl.nix
+++ b/nixos/tests/tinywl.nix
@@ -3,7 +3,7 @@
 {
   name = "tinywl";
   meta = {
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 
   nodes.machine =
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 3c10b317bf10..0780b6812c7d 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -184,7 +184,7 @@ rec {
       longDescription = "Gammastep" + lib.removePrefix "Redshift" redshift.meta.longDescription;
       homepage = "https://gitlab.com/chinstrap/gammastep";
       mainProgram = "gammastep";
-      maintainers = (with lib.maintainers; [ primeos ]) ++ redshift.meta.maintainers;
+      maintainers = (with lib.maintainers; [ ]) ++ redshift.meta.maintainers;
     };
   };
 }
diff --git a/pkgs/applications/networking/newsreaders/quiterss/default.nix b/pkgs/applications/networking/newsreaders/quiterss/default.nix
index 33c42b4eec21..a834a1b489b1 100644
--- a/pkgs/applications/networking/newsreaders/quiterss/default.nix
+++ b/pkgs/applications/networking/newsreaders/quiterss/default.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/QuiteRSS/quiterss/blob/${version}/CHANGELOG";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 997d2cc38e10..5f5c0e62d8a9 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -91,7 +91,6 @@ buildPythonApplication rec {
     changelog = "https://github.com/nicolargo/glances/blob/${src.tag}/NEWS.rst";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [
-      primeos
       koral
     ];
   };
diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 4064b1a29c8f..962b8955c2ee 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -570,7 +570,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      primeos
       wmertens
       globin
       kashw2
diff --git a/pkgs/by-name/am/aml/package.nix b/pkgs/by-name/am/aml/package.nix
index ffb1e33a9211..1c7e23294721 100644
--- a/pkgs/by-name/am/aml/package.nix
+++ b/pkgs/by-name/am/aml/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     license = licenses.isc;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index d11cb43ba4fd..f556a169313c 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.hjdskes.nl/projects/cage/";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "cage";
   };
 })
diff --git a/pkgs/by-name/da/dav1d/package.nix b/pkgs/by-name/da/dav1d/package.nix
index de06c7b1c428..fdd843312685 100644
--- a/pkgs/by-name/da/dav1d/package.nix
+++ b/pkgs/by-name/da/dav1d/package.nix
@@ -87,6 +87,6 @@ stdenv.mkDerivation rec {
     # More technical: https://code.videolan.org/videolan/dav1d/blob/${version}/NEWS
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/dy/dynamips/package.nix b/pkgs/by-name/dy/dynamips/package.nix
index 945e5a185b9e..baf34a98f0a5 100644
--- a/pkgs/by-name/dy/dynamips/package.nix
+++ b/pkgs/by-name/dy/dynamips/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     mainProgram = "dynamips";
     maintainers = with lib.maintainers; [
-      primeos
       anthonyroussel
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/fi/fim/package.nix b/pkgs/by-name/fi/fim/package.nix
index d31448da9c88..5e5cf53f3031 100644
--- a/pkgs/by-name/fi/fim/package.nix
+++ b/pkgs/by-name/fi/fim/package.nix
@@ -98,6 +98,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.nongnu.org/fbi-improved/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/fs/fscrypt-experimental/package.nix b/pkgs/by-name/fs/fscrypt-experimental/package.nix
index af44287c4ac1..1c0b7594fd1c 100644
--- a/pkgs/by-name/fs/fscrypt-experimental/package.nix
+++ b/pkgs/by-name/fs/fscrypt-experimental/package.nix
@@ -57,6 +57,6 @@ buildGoModule rec {
     changelog = "https://github.com/google/fscrypt/releases/tag/v${version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/fs/fscryptctl/package.nix b/pkgs/by-name/fs/fscryptctl/package.nix
index b4ff999b3702..88257b1da3df 100644
--- a/pkgs/by-name/fs/fscryptctl/package.nix
+++ b/pkgs/by-name/fs/fscryptctl/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/google/fscryptctl/blob/master/NEWS.md";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/fw/fwknop/package.nix b/pkgs/by-name/fw/fwknop/package.nix
index 86439c245e78..48bfd7428bc3 100644
--- a/pkgs/by-name/fw/fwknop/package.nix
+++ b/pkgs/by-name/fw/fwknop/package.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.cipherdyne.org/fwknop/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/gn/gn/generic.nix b/pkgs/by-name/gn/gn/generic.nix
index 37f2fe251513..98328fcd97f3 100644
--- a/pkgs/by-name/gn/gn/generic.nix
+++ b/pkgs/by-name/gn/gn/generic.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       stesie
       matthewbauer
-      primeos
     ];
   };
 }
diff --git a/pkgs/by-name/go/goobook/package.nix b/pkgs/by-name/go/goobook/package.nix
index b48bb251f40d..f7c0f6cb97f0 100644
--- a/pkgs/by-name/go/goobook/package.nix
+++ b/pkgs/by-name/go/goobook/package.nix
@@ -62,6 +62,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://gitlab.com/goobook/goobook";
     changelog = "https://gitlab.com/goobook/goobook/-/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/in/iniparser/package.nix b/pkgs/by-name/in/iniparser/package.nix
index 0477d9ac5cf0..fb8d7e48ea60 100644
--- a/pkgs/by-name/in/iniparser/package.nix
+++ b/pkgs/by-name/in/iniparser/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     platforms = platforms.unix;
     pkgConfigModules = [ "iniparser" ];
-    maintainers = [ maintainers.primeos ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index f2fa309289f8..51e77c023f7d 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
-      primeos
       fpletz
       globin
     ];
diff --git a/pkgs/by-name/is/isync/package.nix b/pkgs/by-name/is/isync/package.nix
index 1a0864249264..23d6dad5bbc1 100644
--- a/pkgs/by-name/is/isync/package.nix
+++ b/pkgs/by-name/is/isync/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "mbsync";
   };
 })
diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 5d22aa36fbe2..103835f010e0 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -128,7 +128,6 @@ stdenv.mkDerivation rec {
     homepage = "https://aomedia.org/av1-features/get-started/";
     changelog = "https://aomedia.googlesource.com/aom/+/refs/tags/v${version}/CHANGELOG";
     maintainers = with lib.maintainers; [
-      primeos
       kiloreux
       dandellion
     ];
diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
index 9ddf95cdbc1c..3d0d6501016a 100644
--- a/pkgs/by-name/li/libdrm/package.nix
+++ b/pkgs/by-name/li/libdrm/package.nix
@@ -83,6 +83,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     platforms = lib.subtractLists platforms.darwin platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index 665a7bb1fdb6..becaba64f22a 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -112,6 +112,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     # https://gitlab.freedesktop.org/glvnd/libglvnd/-/issues/212
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/li/libmd/package.nix b/pkgs/by-name/li/libmd/package.nix
index 72c8ffda720b..6924c0cd3a67 100644
--- a/pkgs/by-name/li/libmd/package.nix
+++ b/pkgs/by-name/li/libmd/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       beerware
       publicDomain
     ];
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/libplacebo/package.nix b/pkgs/by-name/li/libplacebo/package.nix
index 4f95dedd5683..82bb4c3c6e6a 100644
--- a/pkgs/by-name/li/libplacebo/package.nix
+++ b/pkgs/by-name/li/libplacebo/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     homepage = "https://code.videolan.org/videolan/libplacebo";
     changelog = "https://code.videolan.org/videolan/libplacebo/-/tags/v${version}";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/li/libplacebo_5/package.nix b/pkgs/by-name/li/libplacebo_5/package.nix
index a7e3c38a9a3b..a4e5cb5e1c51 100644
--- a/pkgs/by-name/li/libplacebo_5/package.nix
+++ b/pkgs/by-name/li/libplacebo_5/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     homepage = "https://code.videolan.org/videolan/libplacebo";
     changelog = "https://code.videolan.org/videolan/libplacebo/-/tags/v${version}";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index ccb97bbf0db7..3a35ac192a2e 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/xkbcommon/libxkbcommon/blob/xkbcommon-${finalAttrs.version}/NEWS.md";
     license = licenses.mit;
     maintainers = with maintainers; [
-      primeos
       ttuegel
     ];
     mainProgram = "xkbcli";
diff --git a/pkgs/by-name/ls/lsb-release/package.nix b/pkgs/by-name/ls/lsb-release/package.nix
index 9a4ce5ee4935..2a0dac91bcb9 100644
--- a/pkgs/by-name/ls/lsb-release/package.nix
+++ b/pkgs/by-name/ls/lsb-release/package.nix
@@ -22,7 +22,7 @@ replaceVarsWith {
     description = "Prints certain LSB (Linux Standard Base) and Distribution information";
     mainProgram = "lsb_release";
     license = [ licenses.mit ];
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/mo/monkeysphere/package.nix b/pkgs/by-name/mo/monkeysphere/package.nix
index 249c4b9e26a7..a27fe91a8f71 100644
--- a/pkgs/by-name/mo/monkeysphere/package.nix
+++ b/pkgs/by-name/mo/monkeysphere/package.nix
@@ -137,6 +137,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/pg/pgpdump/package.nix b/pkgs/by-name/pg/pgpdump/package.nix
index 77eaec1928cc..0c54efb558ae 100644
--- a/pkgs/by-name/pg/pgpdump/package.nix
+++ b/pkgs/by-name/pg/pgpdump/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.mew.org/~kazu/proj/pgpdump/en/";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/sc/scdoc/package.nix b/pkgs/by-name/sc/scdoc/package.nix
index c22e194d6390..2ad334ecfaab 100644
--- a/pkgs/by-name/sc/scdoc/package.nix
+++ b/pkgs/by-name/sc/scdoc/package.nix
@@ -43,9 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.sr.ht/~sircmpwn/scdoc/refs/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     mainProgram = "scdoc";
-    maintainers = with lib.maintainers; [
-      primeos
-    ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/si/signing-party/package.nix b/pkgs/by-name/si/signing-party/package.nix
index f0d0b2b70349..0308dd250461 100644
--- a/pkgs/by-name/si/signing-party/package.nix
+++ b/pkgs/by-name/si/signing-party/package.nix
@@ -307,7 +307,7 @@ stdenv.mkDerivation rec {
       gpl2Plus
       gpl3Plus
     ];
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ss/sshfs-fuse/common.nix b/pkgs/by-name/ss/sshfs-fuse/common.nix
index ba1a0fd975a5..e5a89b6eda86 100644
--- a/pkgs/by-name/ss/sshfs-fuse/common.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/common.nix
@@ -87,6 +87,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/libfuse/sshfs";
     license = licenses.gpl2Plus;
     mainProgram = "sshfs";
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 22707fc19d99..e54aba0a2a9c 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -138,7 +138,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      primeos
       synthetica
     ];
     mainProgram = "sway";
diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 846a4d5d19b3..3f24ffb75864 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     mainProgram = "swaybg";
     maintainers = with maintainers; [
-      primeos
       ryan4yin
     ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
index 9023cb5af80e..447fb3556b98 100644
--- a/pkgs/by-name/sw/swayidle/package.nix
+++ b/pkgs/by-name/sw/swayidle/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     mainProgram = "swayidle";
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/sw/swaylock/package.nix b/pkgs/by-name/sw/swaylock/package.nix
index 7b174b6ed5fd..6fbb1f4a2705 100644
--- a/pkgs/by-name/sw/swaylock/package.nix
+++ b/pkgs/by-name/sw/swaylock/package.nix
@@ -66,6 +66,6 @@ stdenv.mkDerivation rec {
     mainProgram = "swaylock";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
index 3ff1884291f9..541f5b4d0b16 100644
--- a/pkgs/by-name/ub/ubridge/package.nix
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     mainProgram = "ubridge";
     maintainers = with lib.maintainers; [
-      primeos
       anthonyroussel
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/wa/wayland-utils/package.nix b/pkgs/by-name/wa/wayland-utils/package.nix
index c938f9a0dfa1..ad32f5b4b861 100644
--- a/pkgs/by-name/wa/wayland-utils/package.nix
+++ b/pkgs/by-name/wa/wayland-utils/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.freedesktop.org/wayland/wayland-utils";
     license = licenses.mit; # Expat version
     platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     mainProgram = "wayland-info";
   };
 }
diff --git a/pkgs/by-name/we/weston/package.nix b/pkgs/by-name/we/weston/package.nix
index 8c31cb0b22a0..77e86efce8be 100644
--- a/pkgs/by-name/we/weston/package.nix
+++ b/pkgs/by-name/we/weston/package.nix
@@ -148,7 +148,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "weston";
     maintainers = with maintainers; [
-      primeos
       qyliss
     ];
   };
diff --git a/pkgs/by-name/we/wev/package.nix b/pkgs/by-name/we/wev/package.nix
index 6a71fa877c51..49e7a054f891 100644
--- a/pkgs/by-name/we/wev/package.nix
+++ b/pkgs/by-name/we/wev/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
       X11 tool xev.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.linux;
     mainProgram = "wev";
   };
diff --git a/pkgs/by-name/wl/wlsunset/package.nix b/pkgs/by-name/wl/wlsunset/package.nix
index e46433eb715d..829d2358777c 100644
--- a/pkgs/by-name/wl/wlsunset/package.nix
+++ b/pkgs/by-name/wl/wlsunset/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     changelog = "https://git.sr.ht/~kennylevinsen/wlsunset/refs/${version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "wlsunset";
   };
 }
diff --git a/pkgs/by-name/wo/wob/package.nix b/pkgs/by-name/wo/wob/package.nix
index dd01c61248aa..e34fb58ad77e 100644
--- a/pkgs/by-name/wo/wob/package.nix
+++ b/pkgs/by-name/wo/wob/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     '';
     changelog = "https://github.com/francma/wob/releases/tag/${version}";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.linux;
     mainProgram = "wob";
   };
diff --git a/pkgs/by-name/ws/wshowkeys/package.nix b/pkgs/by-name/ws/wshowkeys/package.nix
index a653674c9572..bd39242ff50f 100644
--- a/pkgs/by-name/ws/wshowkeys/package.nix
+++ b/pkgs/by-name/ws/wshowkeys/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation {
     # TODO: gpl3Only or gpl3Plus (ask upstream)?
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      primeos
       berbiche
     ];
     mainProgram = "wshowkeys";
diff --git a/pkgs/development/libraries/libliftoff/generic.nix b/pkgs/development/libraries/libliftoff/generic.nix
index e2998ee8f39c..ec43f0fab120 100644
--- a/pkgs/development/libraries/libliftoff/generic.nix
+++ b/pkgs/development/libraries/libliftoff/generic.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      primeos
       Scrumplex
     ];
   };
diff --git a/pkgs/development/libraries/mesa/common.nix b/pkgs/development/libraries/mesa/common.nix
index 0df3d11ae01b..d6377d6de7da 100644
--- a/pkgs/development/libraries/mesa/common.nix
+++ b/pkgs/development/libraries/mesa/common.nix
@@ -32,7 +32,6 @@ rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       k900
-      primeos
       vcunat
     ]; # Help is welcome :)
   };
diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 388184f03da0..7581f1e13c1b 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -117,7 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit; # Expat version
     platforms = platforms.unix;
     maintainers = with maintainers; [
-      primeos
       codyopel
       qyliss
     ];
diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
index e00b80d4b5ec..8f3a49301c02 100644
--- a/pkgs/development/libraries/wayland/protocols.nix
+++ b/pkgs/development/libraries/wayland/protocols.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/wayland/wayland-protocols";
     license = lib.licenses.mit; # Expat version
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
     pkgConfigModules = [ "wayland-protocols" ];
   };
 
diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 22d444dd68fc..639d0c9b9666 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -130,7 +130,6 @@ let
         license = lib.licenses.mit;
         platforms = lib.platforms.linux;
         maintainers = with lib.maintainers; [
-          primeos
           synthetica
           rewine
         ];
diff --git a/pkgs/development/python-modules/aiohttp-cors/default.nix b/pkgs/development/python-modules/aiohttp-cors/default.nix
index 52d2314204f6..c6625576d692 100644
--- a/pkgs/development/python-modules/aiohttp-cors/default.nix
+++ b/pkgs/development/python-modules/aiohttp-cors/default.nix
@@ -47,6 +47,6 @@ buildPythonPackage rec {
     description = "CORS support for aiohttp";
     homepage = "https://github.com/aio-libs/aiohttp-cors";
     license = licenses.asl20;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
index e9b09ba1e0ec..1baa766af1ad 100644
--- a/pkgs/development/python-modules/keyutils/default.nix
+++ b/pkgs/development/python-modules/keyutils/default.nix
@@ -40,6 +40,6 @@ buildPythonPackage rec {
     description = "Set of python bindings for keyutils";
     homepage = "https://github.com/sassoftware/python-keyutils";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/raven/default.nix b/pkgs/development/python-modules/raven/default.nix
index ac4f03faaa78..d6f52aeb5fab 100644
--- a/pkgs/development/python-modules/raven/default.nix
+++ b/pkgs/development/python-modules/raven/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     mainProgram = "raven";
     homepage = "https://github.com/getsentry/raven-python";
     license = [ lib.licenses.bsd3 ];
-    maintainers = with lib.maintainers; [ primeos ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
index f1d41aa69c71..500cf732b92c 100644
--- a/pkgs/development/python-modules/scapy/default.nix
+++ b/pkgs/development/python-modules/scapy/default.nix
@@ -125,7 +125,6 @@ buildPythonPackage rec {
     license = licenses.gpl2Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [
-      primeos
       bjornfor
     ];
   };
diff --git a/pkgs/development/tools/selenium/chromedriver/binary.nix b/pkgs/development/tools/selenium/chromedriver/binary.nix
index 5274d495444a..cdc438ad6b95 100644
--- a/pkgs/development/tools/selenium/chromedriver/binary.nix
+++ b/pkgs/development/tools/selenium/chromedriver/binary.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     '';
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.bsd3;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     # Note from primeos: By updating Chromium I also update Google Chrome and
     # ChromeDriver.
     platforms = platforms.darwin;
diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 7b8bb3b4d631..e2d170865c2a 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -150,7 +150,6 @@ stdenv.mkDerivation rec {
       lgpl21Only
     ];
     maintainers = with lib.maintainers; [
-      primeos
       oxalica
     ];
     outputsToInstall = [ "bin" ];
diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
index 41e35194e6c7..51c10e41a68c 100644
--- a/pkgs/os-specific/linux/iputils/default.nix
+++ b/pkgs/os-specific/linux/iputils/default.nix
@@ -96,6 +96,6 @@ stdenv.mkDerivation rec {
       bsd3
     ];
     platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index 5b1da766216c..c1acd5e5320d 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
       unicode-dfs-2015
     ];
     platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
     teams = [ teams.android ];
   };
 }
diff --git a/pkgs/tools/security/bundler-audit/default.nix b/pkgs/tools/security/bundler-audit/default.nix
index 07528103a1af..eb67135e889f 100644
--- a/pkgs/tools/security/bundler-audit/default.nix
+++ b/pkgs/tools/security/bundler-audit/default.nix
@@ -29,7 +29,6 @@ bundlerEnv rec {
     changelog = "https://github.com/rubysec/bundler-audit/blob/v${version}/ChangeLog.md";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      primeos
       nicknovitski
     ];
     platforms = platforms.unix;
