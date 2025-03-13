From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove unused arguments
Date: Thu, 13 Mar 2025 16:56:52 +0000
Message-ID: <389555.patch.670aba9a6466@nixpkgs.nixlore.dev>
In-Reply-To: <389555@nixpkgs.nixlore.dev>
References: <389555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389555/commits/670aba9a6466402aa89ecba25f3414c020a9f538
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/local.nix                      | 1 -
 pkgs/applications/audio/musescore/default.nix                 | 1 -
 pkgs/applications/graphics/hdrmerge/default.nix               | 1 -
 pkgs/applications/misc/makehuman/default.nix                  | 1 -
 pkgs/applications/misc/osmscout-server/default.nix            | 1 -
 pkgs/applications/misc/survex/default.nix                     | 1 -
 pkgs/applications/misc/sweethome3d/darwin.nix                 | 2 --
 pkgs/applications/misc/sweethome3d/linux.nix                  | 1 -
 .../networking/irc/weechat/scripts/wee-slack/default.nix      | 1 -
 pkgs/applications/radio/gnuradio/default.nix                  | 1 -
 pkgs/applications/science/misc/graphia/default.nix            | 1 -
 pkgs/applications/version-management/git/default.nix          | 2 +-
 pkgs/by-name/ab/abiword/package.nix                           | 1 -
 pkgs/by-name/ag/age/package.nix                               | 1 -
 pkgs/by-name/ah/ahk_x11/package.nix                           | 4 ----
 pkgs/by-name/ai/airwindows/package.nix                        | 1 -
 pkgs/by-name/al/alephone/package.nix                          | 1 -
 pkgs/by-name/al/almanah/package.nix                           | 1 -
 pkgs/by-name/al/alsa-lib/package.nix                          | 1 -
 pkgs/by-name/ap/apt-cacher-ng/package.nix                     | 1 -
 pkgs/by-name/ar/arj/package.nix                               | 1 -
 pkgs/by-name/bc/bcachefs-tools/package.nix                    | 1 -
 pkgs/by-name/be/bespokesynth/package.nix                      | 1 -
 pkgs/by-name/bl/blendfarm/package.nix                         | 1 -
 pkgs/by-name/bp/bpftools/package.nix                          | 1 -
 pkgs/by-name/bp/bpftrace/package.nix                          | 1 -
 pkgs/by-name/bt/btor2tools/package.nix                        | 1 -
 pkgs/by-name/cl/clanlib/package.nix                           | 1 -
 pkgs/by-name/cu/culvert/package.nix                           | 1 -
 pkgs/by-name/dd/ddccontrol/package.nix                        | 1 -
 pkgs/by-name/di/digikam/package.nix                           | 2 --
 pkgs/by-name/ec/ecsk/package.nix                              | 1 -
 pkgs/by-name/ef/efivar/package.nix                            | 1 -
 pkgs/by-name/em/emulationstation-de/package.nix               | 1 -
 pkgs/by-name/en/envio/package.nix                             | 1 -
 pkgs/by-name/ev/evolve-core/package.nix                       | 1 -
 pkgs/by-name/fc/fcft/package.nix                              | 1 -
 pkgs/by-name/fl/flashprog/package.nix                         | 1 -
 pkgs/by-name/fl/flycast/package.nix                           | 1 -
 pkgs/by-name/fw/fwupd-efi/package.nix                         | 1 -
 pkgs/by-name/gi/gimme-aws-creds/package.nix                   | 1 -
 pkgs/by-name/gi/gitlab-container-registry/package.nix         | 1 -
 pkgs/by-name/gl/glamoroustoolkit/package.nix                  | 2 --
 pkgs/by-name/go/goat-cli/package.nix                          | 1 -
 pkgs/by-name/ha/hashes/package.nix                            | 2 --
 pkgs/by-name/ha/haunt/package.nix                             | 1 -
 pkgs/by-name/im/immich-machine-learning/package.nix           | 1 -
 pkgs/by-name/im/immich/package.nix                            | 1 -
 pkgs/by-name/in/insulator2/package.nix                        | 1 -
 pkgs/by-name/in/intel-gpu-tools/package.nix                   | 1 -
 pkgs/by-name/ja/jackass/package.nix                           | 1 -
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix                   | 1 -
 pkgs/by-name/km/kmscon/package.nix                            | 1 -
 pkgs/by-name/lb/lbdb/package.nix                              | 1 -
 pkgs/by-name/li/libgit2-glib/package.nix                      | 1 -
 pkgs/by-name/li/libkeyfinder/package.nix                      | 1 -
 pkgs/by-name/li/liblangtag/package.nix                        | 1 -
 pkgs/by-name/li/libtapi/package.nix                           | 1 -
 pkgs/by-name/li/libvisual/package.nix                         | 1 -
 pkgs/by-name/li/libxls/package.nix                            | 1 -
 pkgs/by-name/li/light/package.nix                             | 1 -
 pkgs/by-name/li/livekit-libwebrtc/sources.nix                 | 2 --
 pkgs/by-name/me/meli/package.nix                              | 1 -
 pkgs/by-name/mm/mmex/package.nix                              | 1 -
 pkgs/by-name/mu/mumps/package.nix                             | 2 --
 pkgs/by-name/mu/mupen64plus/package.nix                       | 1 -
 pkgs/by-name/ni/nim-1_0/package.nix                           | 3 ---
 pkgs/by-name/ni/nim-2_0/package.nix                           | 3 ---
 pkgs/by-name/od/odoo/package.nix                              | 1 -
 pkgs/by-name/ol/ollama/package.nix                            | 1 -
 pkgs/by-name/op/opengist/package.nix                          | 1 -
 pkgs/by-name/op/openjfx/package.nix                           | 2 --
 pkgs/by-name/ox/oxefmsynth/package.nix                        | 1 -
 pkgs/by-name/pd/pdal/package.nix                              | 1 -
 pkgs/by-name/pd/pdsadmin/package.nix                          | 1 -
 pkgs/by-name/pe/peakperf/package.nix                          | 1 -
 pkgs/by-name/ph/phash/package.nix                             | 1 -
 pkgs/by-name/po/podman/package.nix                            | 1 -
 pkgs/by-name/po/pop-hp-wallpapers/package.nix                 | 1 -
 pkgs/by-name/po/pop-wallpapers/package.nix                    | 1 -
 pkgs/by-name/po/porn-vault/package.nix                        | 3 ---
 pkgs/by-name/qh/qhexedit2/package.nix                         | 1 -
 pkgs/by-name/ra/raze/package.nix                              | 1 -
 pkgs/by-name/rt/rtkit/package.nix                             | 1 -
 pkgs/by-name/rt/rtorrent/package.nix                          | 1 -
 pkgs/by-name/rt/rtz/package.nix                               | 1 -
 pkgs/by-name/se/setbfree/package.nix                          | 1 -
 pkgs/by-name/si/simg2img/package.nix                          | 1 -
 pkgs/by-name/so/sope/package.nix                              | 2 +-
 pkgs/by-name/ss/ssh-mitm/package.nix                          | 1 -
 pkgs/by-name/ss/ssm-session-manager-plugin/package.nix        | 1 -
 pkgs/by-name/st/streamdeck-ui/package.nix                     | 1 -
 pkgs/by-name/su/superlu_dist/package.nix                      | 1 -
 pkgs/by-name/sw/swtpm/package.nix                             | 1 -
 pkgs/by-name/sy/syncterm/package.nix                          | 1 -
 pkgs/by-name/sy/system76-wallpapers/package.nix               | 1 -
 pkgs/by-name/ta/taglib_extras/package.nix                     | 1 -
 pkgs/by-name/tm/tmux/package.nix                              | 1 -
 pkgs/by-name/to/tomato-c/package.nix                          | 1 -
 pkgs/by-name/un/unblob/package.nix                            | 1 -
 pkgs/by-name/vi/viewnior/package.nix                          | 1 -
 pkgs/by-name/vm/vmware-workstation/package.nix                | 1 -
 pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix             | 1 -
 pkgs/by-name/vu/vulkan-loader/package.nix                     | 1 -
 pkgs/by-name/wa/warp/package.nix                              | 1 -
 pkgs/by-name/xd/xdg-utils/package.nix                         | 1 -
 pkgs/desktops/lomiri/applications/lomiri/default.nix          | 2 --
 .../lomiri/services/lomiri-indicator-network/default.nix      | 1 -
 pkgs/development/compilers/dotnet/vmr.nix                     | 1 -
 pkgs/development/compilers/gcc/default.nix                    | 2 +-
 pkgs/development/coq-modules/smtcoq/default.nix               | 2 --
 pkgs/development/libraries/gnutls/default.nix                 | 1 -
 pkgs/development/libraries/gstreamer/rs/default.nix           | 1 -
 pkgs/development/libraries/kompute/default.nix                | 1 -
 pkgs/development/libraries/mesa/darwin.nix                    | 1 -
 .../libraries/science/chemistry/avogadrolibs/default.nix      | 1 -
 pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix    | 2 --
 pkgs/development/php-packages/apcu/default.nix                | 1 -
 pkgs/development/php-packages/composer/default.nix            | 1 -
 pkgs/development/python-modules/aiojobs/default.nix           | 1 -
 pkgs/development/python-modules/aioresponses/default.nix      | 1 -
 pkgs/development/python-modules/ancp-bids/default.nix         | 1 -
 pkgs/development/python-modules/aplpy/default.nix             | 2 --
 pkgs/development/python-modules/brian2/default.nix            | 1 -
 pkgs/development/python-modules/cartopy/default.nix           | 1 -
 pkgs/development/python-modules/cocotb/default.nix            | 1 -
 pkgs/development/python-modules/crate/default.nix             | 1 -
 pkgs/development/python-modules/fontparts/default.nix         | 1 -
 pkgs/development/python-modules/glances-api/default.nix       | 1 -
 pkgs/development/python-modules/hcs-utils/default.nix         | 1 -
 pkgs/development/python-modules/img2pdf/default.nix           | 1 -
 pkgs/development/python-modules/ipwhois/default.nix           | 1 -
 pkgs/development/python-modules/libmambapy/default.nix        | 1 -
 pkgs/development/python-modules/liquidctl/default.nix         | 1 -
 pkgs/development/python-modules/ml-collections/default.nix    | 2 --
 pkgs/development/python-modules/monai/default.nix             | 1 -
 .../opentelemetry-instrumentation-grpc/default.nix            | 1 -
 .../opentelemetry-instrumentation-redis/default.nix           | 2 --
 pkgs/development/python-modules/pgpy/default.nix              | 1 -
 pkgs/development/python-modules/pocketsphinx/default.nix      | 3 ---
 pkgs/development/python-modules/pypdf/default.nix             | 1 -
 pkgs/development/python-modules/pyside6/default.nix           | 1 -
 pkgs/development/python-modules/python-dbusmock/default.nix   | 1 -
 pkgs/development/python-modules/pythran/default.nix           | 1 -
 pkgs/development/python-modules/radio-beam/default.nix        | 1 -
 pkgs/development/python-modules/rio-tiler/default.nix         | 1 -
 pkgs/development/python-modules/schema-salad/default.nix      | 1 -
 pkgs/development/python-modules/spake2/default.nix            | 1 -
 pkgs/development/python-modules/sqlfmt/default.nix            | 1 -
 pkgs/development/python-modules/symspellpy/default.nix        | 1 -
 pkgs/development/python-modules/trainer/default.nix           | 2 --
 pkgs/development/python-modules/traits/default.nix            | 1 -
 pkgs/development/python-modules/ufo2ft/default.nix            | 1 -
 pkgs/development/python-modules/xarray/default.nix            | 1 -
 pkgs/development/python-modules/xdis/default.nix              | 1 -
 pkgs/development/tools/build-managers/xmake/default.nix       | 1 -
 pkgs/development/tools/misc/binutils/default.nix              | 1 -
 pkgs/development/web/nodejs/v22.nix                           | 2 +-
 pkgs/games/0ad/game.nix                                       | 2 --
 pkgs/games/cataclysm-dda/git.nix                              | 2 +-
 pkgs/games/scummvm/default.nix                                | 1 -
 pkgs/os-specific/bsd/netbsd/default.nix                       | 1 -
 .../darwin/apple-source-releases/shell_cmds/package.nix       | 1 -
 pkgs/os-specific/darwin/apple-source-releases/top/package.nix | 1 -
 pkgs/os-specific/linux/ajantv2/default.nix                    | 2 --
 pkgs/os-specific/linux/kernel/perf/default.nix                | 1 -
 pkgs/os-specific/linux/trace-cmd/kernelshark.nix              | 3 ---
 pkgs/os-specific/linux/vendor-reset/default.nix               | 1 -
 pkgs/os-specific/linux/zfs/unstable.nix                       | 1 -
 pkgs/servers/sql/postgresql/ext/pg_bigm.nix                   | 2 --
 pkgs/tools/package-management/lix/default.nix                 | 1 -
 171 files changed, 5 insertions(+), 201 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/local.nix b/pkgs/applications/audio/mopidy/local.nix
index 10613e532944..ccaf71275967 100644
--- a/pkgs/applications/audio/mopidy/local.nix
+++ b/pkgs/applications/audio/mopidy/local.nix
@@ -3,7 +3,6 @@
   mopidy,
   python3Packages,
   fetchPypi,
-  fetchpatch,
 }:
 
 python3Packages.buildPythonApplication rec {
diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index 04253607aadb..b737e70d2a12 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   wrapGAppsHook3,
   wrapQtAppsHook,
diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
index 1c8eb7256268..5199cfe6c06a 100644
--- a/pkgs/applications/graphics/hdrmerge/default.nix
+++ b/pkgs/applications/graphics/hdrmerge/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   mkDerivation,
-  fetchpatch,
   fetchFromGitHub,
   cmake,
   qtbase,
diff --git a/pkgs/applications/misc/makehuman/default.nix b/pkgs/applications/misc/makehuman/default.nix
index 04cc4e5c0d5c..c52ae1b813a3 100644
--- a/pkgs/applications/misc/makehuman/default.nix
+++ b/pkgs/applications/misc/makehuman/default.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  fetchpatch,
   fetchFromGitHub,
   python3,
   qtbase,
diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
index a06269390b4e..c7680b8f2dfb 100644
--- a/pkgs/applications/misc/osmscout-server/default.nix
+++ b/pkgs/applications/misc/osmscout-server/default.nix
@@ -2,7 +2,6 @@
   lib,
   mkDerivation,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   qmake,
   qttools,
diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
index a3e42d9121fb..77d0a5ccfa1b 100644
--- a/pkgs/applications/misc/survex/default.nix
+++ b/pkgs/applications/misc/survex/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   Carbon,
   Cocoa,
   ffmpeg,
diff --git a/pkgs/applications/misc/sweethome3d/darwin.nix b/pkgs/applications/misc/sweethome3d/darwin.nix
index 9903a858487c..0c5571895b69 100644
--- a/pkgs/applications/misc/sweethome3d/darwin.nix
+++ b/pkgs/applications/misc/sweethome3d/darwin.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  fetchzip,
-  fetchurl,
   makeBinaryWrapper,
   zulu,
   ant,
diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index af5fcdefa8a2..11d5fee2ffb9 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchzip,
   fetchurl,
   makeWrapper,
   makeDesktopItem,
diff --git a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix b/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
index 0bc1513982aa..443738ff08a1 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/wee-slack/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   replaceVars,
   buildEnv,
   fetchFromGitHub,
diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 03cac515b846..2f69d3c21a96 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 # Remove gcc and python references
 , removeReferencesTo
diff --git a/pkgs/applications/science/misc/graphia/default.nix b/pkgs/applications/science/misc/graphia/default.nix
index 0ae0622a6d40..3c518d53b81d 100644
--- a/pkgs/applications/science/misc/graphia/default.nix
+++ b/pkgs/applications/science/misc/graphia/default.nix
@@ -3,7 +3,6 @@
 , cmake
 , git
 , fetchFromGitHub
-, fetchpatch
 , wrapQtAppsHook
 , qtbase
 , qtdeclarative
diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 1db350850804..c2a2780cd2a2 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, fetchpatch, lib, stdenv, buildPackages
+{ fetchurl, lib, stdenv, buildPackages
 , curl, openssl, zlib, expat, perlPackages, python3, gettext, cpio
 , gnugrep, gnused, gawk, coreutils # needed at runtime by git-filter-branch etc
 , openssh, pcre2, bash
diff --git a/pkgs/by-name/ab/abiword/package.nix b/pkgs/by-name/ab/abiword/package.nix
index d26ef4b984c9..37e919caf1bb 100644
--- a/pkgs/by-name/ab/abiword/package.nix
+++ b/pkgs/by-name/ab/abiword/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   autoreconfHook269,
   autoconf-archive,
   pkg-config,
diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 00cd7e4e24f3..da7380a91475 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
 }:
 
diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
index 8b539be7f6c2..f31fe47f1127 100644
--- a/pkgs/by-name/ah/ahk_x11/package.nix
+++ b/pkgs/by-name/ah/ahk_x11/package.nix
@@ -1,12 +1,8 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   crystal_1_11,
   copyDesktopItems,
-  linkFarm,
-  fetchgit,
-
   gtk3,
   libxkbcommon,
   xorg,
diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index f2b324e50411..ab1254a0bb64 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  fetchzip,
   lib,
   cmake,
   nix-update-script,
diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 92cf6667f6c3..5625e8f0671e 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch2,
   alsa-lib,
   boost,
   curl,
diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
index 038127c1395c..d5635b6d51fa 100644
--- a/pkgs/by-name/al/almanah/package.nix
+++ b/pkgs/by-name/al/almanah/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   atk,
   cairo,
   desktop-file-utils,
diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index 2ae87a0533a1..aa7fa40daba8 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   alsa-topology-conf,
   alsa-ucm-conf,
   testers,
diff --git a/pkgs/by-name/ap/apt-cacher-ng/package.nix b/pkgs/by-name/ap/apt-cacher-ng/package.nix
index 150bc4d7c157..c6acb16e156d 100644
--- a/pkgs/by-name/ap/apt-cacher-ng/package.nix
+++ b/pkgs/by-name/ap/apt-cacher-ng/package.nix
@@ -5,7 +5,6 @@
   cmake,
   doxygen,
   fetchurl,
-  fetchpatch,
   fuse,
   libevent,
   xz,
diff --git a/pkgs/by-name/ar/arj/package.nix b/pkgs/by-name/ar/arj/package.nix
index 55a1dfdc3a2a..e094a87cd245 100644
--- a/pkgs/by-name/ar/arj/package.nix
+++ b/pkgs/by-name/ar/arj/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   fetchzip,
-  fetchpatch,
   autoreconfHook,
 }:
 
diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 5cab610fb158..da5562d1769a 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   libuuid,
   libsodium,
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index 112c83287565..b0a5136311d6 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchzip,
   gitUpdater,
   apple-sdk_11,
   cmake,
diff --git a/pkgs/by-name/bl/blendfarm/package.nix b/pkgs/by-name/bl/blendfarm/package.nix
index 314de2bcbf3f..ca4e9e144231 100644
--- a/pkgs/by-name/bl/blendfarm/package.nix
+++ b/pkgs/by-name/bl/blendfarm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   buildDotnetModule,
   dotnetCorePackages,
   xz,
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 19841f776862..ada5e96b0ab7 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   linuxHeaders,
   buildPackages,
   libopcodes,
diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 4e648e80b5cb..d172b09cdc7d 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -16,7 +16,6 @@
   flex,
   bison,
   util-linux,
-  fetchpatch,
   nixosTests,
 }:
 
diff --git a/pkgs/by-name/bt/btor2tools/package.nix b/pkgs/by-name/bt/btor2tools/package.nix
index cd361ebca743..0867c6c084df 100644
--- a/pkgs/by-name/bt/btor2tools/package.nix
+++ b/pkgs/by-name/bt/btor2tools/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   fixDarwinDylibNames,
 }:
 
diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index 00a684eb1398..f97087bd9257 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   libGL,
   libpng,
diff --git a/pkgs/by-name/cu/culvert/package.nix b/pkgs/by-name/cu/culvert/package.nix
index a2c69e5df2c5..d8f17cef9ef1 100644
--- a/pkgs/by-name/cu/culvert/package.nix
+++ b/pkgs/by-name/cu/culvert/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
diff --git a/pkgs/by-name/dd/ddccontrol/package.nix b/pkgs/by-name/dd/ddccontrol/package.nix
index 7c8128118049..864381aa4d47 100644
--- a/pkgs/by-name/dd/ddccontrol/package.nix
+++ b/pkgs/by-name/dd/ddccontrol/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   intltool,
   libxml2,
diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 8c33c9cac915..c39ab8df0019 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -4,7 +4,6 @@
   lib,
   fetchFromGitLab,
   fetchgit,
-  fetchpatch,
 
   cmake,
   ninja,
@@ -26,7 +25,6 @@
   exiv2,
   libxml2,
   libxslt,
-  ffmpeg,
   jasper,
   eigen,
   lensfun,
diff --git a/pkgs/by-name/ec/ecsk/package.nix b/pkgs/by-name/ec/ecsk/package.nix
index 6fd712e94744..8076b3028347 100644
--- a/pkgs/by-name/ec/ecsk/package.nix
+++ b/pkgs/by-name/ec/ecsk/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  fetchgit,
 }:
 
 buildGoModule rec {
diff --git a/pkgs/by-name/ef/efivar/package.nix b/pkgs/by-name/ef/efivar/package.nix
index 982e7cff6c16..40a964bfc72c 100644
--- a/pkgs/by-name/ef/efivar/package.nix
+++ b/pkgs/by-name/ef/efivar/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPackages,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   popt,
   mandoc,
diff --git a/pkgs/by-name/em/emulationstation-de/package.nix b/pkgs/by-name/em/emulationstation-de/package.nix
index 1ba44828bb45..773f119c055d 100644
--- a/pkgs/by-name/em/emulationstation-de/package.nix
+++ b/pkgs/by-name/em/emulationstation-de/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchzip,
-  fetchpatch,
   cmake,
   pkg-config,
   alsa-lib,
diff --git a/pkgs/by-name/en/envio/package.nix b/pkgs/by-name/en/envio/package.nix
index 51a774a31ff8..d54fb62c911c 100644
--- a/pkgs/by-name/en/envio/package.nix
+++ b/pkgs/by-name/en/envio/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   darwin,
   gpgme,
diff --git a/pkgs/by-name/ev/evolve-core/package.nix b/pkgs/by-name/ev/evolve-core/package.nix
index 6f6d0e8c0e03..4c94f52eaf3f 100644
--- a/pkgs/by-name/ev/evolve-core/package.nix
+++ b/pkgs/by-name/ev/evolve-core/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchurl,
   fetchFromGitHub,
   flutter327,
   makeDesktopItem,
diff --git a/pkgs/by-name/fc/fcft/package.nix b/pkgs/by-name/fc/fcft/package.nix
index a94570693cfa..7c60607f2f0c 100644
--- a/pkgs/by-name/fc/fcft/package.nix
+++ b/pkgs/by-name/fc/fcft/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitea,
-  fetchpatch,
   pkg-config,
   meson,
   ninja,
diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index d1ced8258354..2a7bedf69ba0 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -1,6 +1,5 @@
 {
   fetchgit,
-  fetchpatch,
   gitUpdater,
   lib,
   libftdi1,
diff --git a/pkgs/by-name/fl/flycast/package.nix b/pkgs/by-name/fl/flycast/package.nix
index 9654efa2591d..9753ca8e4978 100644
--- a/pkgs/by-name/fl/flycast/package.nix
+++ b/pkgs/by-name/fl/flycast/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   pkg-config,
   makeWrapper,
diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index f1a125ede9db..51c99880c287 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   pkg-config,
   meson,
   ninja,
diff --git a/pkgs/by-name/gi/gimme-aws-creds/package.nix b/pkgs/by-name/gi/gimme-aws-creds/package.nix
index 986f8d693fc3..ade8ddb80cce 100644
--- a/pkgs/by-name/gi/gimme-aws-creds/package.nix
+++ b/pkgs/by-name/gi/gimme-aws-creds/package.nix
@@ -2,7 +2,6 @@
   lib,
   installShellFiles,
   python3,
-  fetchPypi,
   fetchFromGitHub,
   nix-update-script,
   testers,
diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index 4447e6c614ea..cab536269c08 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitLab,
-  fetchpatch,
 }:
 
 buildGoModule rec {
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index 2082c57b49a0..892d3f7bcf15 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchzip,
-  fetchurl,
-  patchelf,
   wrapGAppsHook3,
   cairo,
   dbus,
diff --git a/pkgs/by-name/go/goat-cli/package.nix b/pkgs/by-name/go/goat-cli/package.nix
index 3a2fc296436a..58d12c4f5b83 100644
--- a/pkgs/by-name/go/goat-cli/package.nix
+++ b/pkgs/by-name/go/goat-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  fetchpatch,
 }:
 
 buildGoModule rec {
diff --git a/pkgs/by-name/ha/hashes/package.nix b/pkgs/by-name/ha/hashes/package.nix
index 8eb8f3177509..e2911aa8bf30 100644
--- a/pkgs/by-name/ha/hashes/package.nix
+++ b/pkgs/by-name/ha/hashes/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
   nix-update-script,
@@ -14,7 +13,6 @@
   cmake,
   python3Packages,
   appstream,
-  fetchPypi,
   gobject-introspection,
   glib,
 }:
diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
index addfc59018a0..1e11a1330b16 100644
--- a/pkgs/by-name/ha/haunt/package.nix
+++ b/pkgs/by-name/ha/haunt/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   callPackage,
   guile,
diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index e7bf36be8182..574517a2e904 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchFromGitHub,
   immich,
   python3,
   nixosTests,
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 413034eafb0f..0bba7243bf87 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchpatch2,
   python3,
   nodejs,
   node-gyp,
diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 856b1f72c121..9e5d2c2eac0f 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -21,7 +21,6 @@
   rustc,
   jq,
   moreutils,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index 76a5680c7e7f..cd85c9f18f21 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
 
   # build time
   bison,
diff --git a/pkgs/by-name/ja/jackass/package.nix b/pkgs/by-name/ja/jackass/package.nix
index b46723c16776..0f0f7d220b4a 100644
--- a/pkgs/by-name/ja/jackass/package.nix
+++ b/pkgs/by-name/ja/jackass/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchzip,
   pkg-config,
   vst2-sdk,
   wine64,
diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index b208b5255ee3..17b2ef3e9ada 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,6 +1,5 @@
 { ffmpeg_7-full
 , fetchFromGitHub
-, fetchpatch
 , lib
 }:
 
diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index ecdb3f485189..45bac330bbc9 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   libtsm,
   systemdLibs,
diff --git a/pkgs/by-name/lb/lbdb/package.nix b/pkgs/by-name/lb/lbdb/package.nix
index 2fafe782da50..557d248cdbe5 100644
--- a/pkgs/by-name/lb/lbdb/package.nix
+++ b/pkgs/by-name/lb/lbdb/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   perl,
   bsd-finger,
   withAbook ? true,
diff --git a/pkgs/by-name/li/libgit2-glib/package.nix b/pkgs/by-name/li/libgit2-glib/package.nix
index e85c143e0da8..441f1165816f 100644
--- a/pkgs/by-name/li/libgit2-glib/package.nix
+++ b/pkgs/by-name/li/libgit2-glib/package.nix
@@ -14,7 +14,6 @@
   libgit2,
   glib,
   python3,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/li/libkeyfinder/package.nix b/pkgs/by-name/li/libkeyfinder/package.nix
index 350f44dea290..f25158df9913 100644
--- a/pkgs/by-name/li/libkeyfinder/package.nix
+++ b/pkgs/by-name/li/libkeyfinder/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchFromGitHub,
   cmake,
   fftw,
diff --git a/pkgs/by-name/li/liblangtag/package.nix b/pkgs/by-name/li/liblangtag/package.nix
index dde975fd05e8..8022ca523003 100644
--- a/pkgs/by-name/li/liblangtag/package.nix
+++ b/pkgs/by-name/li/liblangtag/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   autoconf-archive,
   gtk-doc,
diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
index 34cf750ec962..012ed846b96a 100644
--- a/pkgs/by-name/li/libtapi/package.nix
+++ b/pkgs/by-name/li/libtapi/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   python3,
diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
index a2a559deccf2..cb7f32925de0 100644
--- a/pkgs/by-name/li/libvisual/package.nix
+++ b/pkgs/by-name/li/libvisual/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   SDL,
   autoreconfHook,
   autoconf-archive,
diff --git a/pkgs/by-name/li/libxls/package.nix b/pkgs/by-name/li/libxls/package.nix
index 29f575863fbe..55c58f9518a6 100644
--- a/pkgs/by-name/li/libxls/package.nix
+++ b/pkgs/by-name/li/libxls/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   autoconf-archive,
 }:
diff --git a/pkgs/by-name/li/light/package.nix b/pkgs/by-name/li/light/package.nix
index aa16262a8d93..71967f767170 100644
--- a/pkgs/by-name/li/light/package.nix
+++ b/pkgs/by-name/li/light/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   autoreconfHook,
   coreutils,
 }:
diff --git a/pkgs/by-name/li/livekit-libwebrtc/sources.nix b/pkgs/by-name/li/livekit-libwebrtc/sources.nix
index d305428d1e8c..1a099d235ebf 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/sources.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/sources.nix
@@ -1,8 +1,6 @@
 {
   fetchFromGitHub,
   fetchFromGitiles,
-  fetchgit,
-  fetchurl,
   runCommand,
   lib,
 }:
diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index aaf2d4857046..321fa21b8b04 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchzip,
-  fetchpatch,
   rustPlatform,
 
   # native build inputs
diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
index 7b7c7523ce94..449ea009b429 100644
--- a/pkgs/by-name/mm/mmex/package.nix
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   appstream,
   cmake,
-  fetchpatch,
   gettext,
   git,
   makeWrapper,
diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index d27f8b5e3a3c..c70f09d5201f 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -1,7 +1,6 @@
 {
   blas,
   fetchzip,
-  fetchpatch,
   gfortran,
   lapack,
   lib,
@@ -12,7 +11,6 @@
   withPtScotch ? mpiSupport,
   stdenv,
   fixDarwinDylibNames,
-  mpi,
   mpiSupport ? false,
   mpiCheckPhaseHook,
   scalapack,
diff --git a/pkgs/by-name/mu/mupen64plus/package.nix b/pkgs/by-name/mu/mupen64plus/package.nix
index 5206d4abc37d..89d055326e77 100644
--- a/pkgs/by-name/mu/mupen64plus/package.nix
+++ b/pkgs/by-name/mu/mupen64plus/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   boost,
   dash,
   freetype,
diff --git a/pkgs/by-name/ni/nim-1_0/package.nix b/pkgs/by-name/ni/nim-1_0/package.nix
index 48b067ef463b..63df8623109e 100644
--- a/pkgs/by-name/ni/nim-1_0/package.nix
+++ b/pkgs/by-name/ni/nim-1_0/package.nix
@@ -1,7 +1,4 @@
 {
-  lib,
-  stdenv,
-  fetchurl,
   nim-unwrapped-1,
   nim,
 }:
diff --git a/pkgs/by-name/ni/nim-2_0/package.nix b/pkgs/by-name/ni/nim-2_0/package.nix
index c03953527578..841bd71ec3e9 100644
--- a/pkgs/by-name/ni/nim-2_0/package.nix
+++ b/pkgs/by-name/ni/nim-2_0/package.nix
@@ -1,7 +1,4 @@
 {
-  lib,
-  stdenv,
-  fetchurl,
   nim-unwrapped-2_0,
   nim-2_2,
 }:
diff --git a/pkgs/by-name/od/odoo/package.nix b/pkgs/by-name/od/odoo/package.nix
index 856ddddd0f94..254459e62081 100644
--- a/pkgs/by-name/od/odoo/package.nix
+++ b/pkgs/by-name/od/odoo/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchgit,
   fetchzip,
   python312,
   rtlcss,
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 6415d0a2bd5d..2bb7c780f314 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGo124Module,
   fetchFromGitHub,
-  fetchpatch,
   buildEnv,
   linkFarm,
   makeWrapper,
diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 000823c3d3ba..9ab36bc952d7 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -4,7 +4,6 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchpatch,
   moreutils,
   jq,
   git,
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 02de38b11506..08cd2edbec5c 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -5,8 +5,6 @@
   stdenv,
   pkgs,
 
-  fetchpatch2,
-
   gradle_8,
   gradle_7,
   perl,
diff --git a/pkgs/by-name/ox/oxefmsynth/package.nix b/pkgs/by-name/ox/oxefmsynth/package.nix
index fb4d66d6a8bd..54d4ff87250c 100644
--- a/pkgs/by-name/ox/oxefmsynth/package.nix
+++ b/pkgs/by-name/ox/oxefmsynth/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchzip,
   libX11,
   vst2-sdk,
 }:
diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
index eec8a789ed9e..4d64c1646f67 100644
--- a/pkgs/by-name/pd/pdal/package.nix
+++ b/pkgs/by-name/pd/pdal/package.nix
@@ -2,7 +2,6 @@
 , stdenv
 , callPackage
 , fetchFromGitHub
-, fetchurl
 , testers
 
 , enableE57 ? lib.meta.availableOn stdenv.hostPlatform libe57format
diff --git a/pkgs/by-name/pd/pdsadmin/package.nix b/pkgs/by-name/pd/pdsadmin/package.nix
index 60a045fdc5fe..3e3e12164f0f 100644
--- a/pkgs/by-name/pd/pdsadmin/package.nix
+++ b/pkgs/by-name/pd/pdsadmin/package.nix
@@ -1,6 +1,5 @@
 {
   stdenvNoCC,
-  fetchFromGitHub,
   bash,
   pds,
   makeBinaryWrapper,
diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
index 379963aac156..b9d958f155f0 100644
--- a/pkgs/by-name/pe/peakperf/package.nix
+++ b/pkgs/by-name/pe/peakperf/package.nix
@@ -9,7 +9,6 @@
   versionCheckHook,
   installShellFiles,
   unstableGitUpdater,
-  fetchpatch,
   autoAddDriverRunpath,
 }:
 
diff --git a/pkgs/by-name/ph/phash/package.nix b/pkgs/by-name/ph/phash/package.nix
index 8f692c6837ad..3ad3419282a0 100644
--- a/pkgs/by-name/ph/phash/package.nix
+++ b/pkgs/by-name/ph/phash/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
   cimg,
   imagemagick,
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 2ef03c82f7ba..48565b2d64cd 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   installShellFiles,
   buildGoModule,
diff --git a/pkgs/by-name/po/pop-hp-wallpapers/package.nix b/pkgs/by-name/po/pop-hp-wallpapers/package.nix
index d65efbda3442..92e10c5e06b1 100644
--- a/pkgs/by-name/po/pop-hp-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-hp-wallpapers/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
   imagemagick,
   nix-update-script,
 }:
diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
index 22c520fba3c3..68dec91ce5e7 100644
--- a/pkgs/by-name/po/pop-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-wallpapers/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
   imagemagick,
   nix-update-script,
 }:
diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
index 68117be33e72..4f529aade0b6 100644
--- a/pkgs/by-name/po/porn-vault/package.nix
+++ b/pkgs/by-name/po/porn-vault/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitLab,
-  fetchurl,
   rustPlatform,
   lib,
   pnpm_9,
@@ -9,8 +8,6 @@
   ffmpeg,
   imagemagick,
   makeWrapper,
-  autoPatchelfHook,
-  writeShellApplication,
 }:
 let
   izzy = rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
index 990c227be3ba..6796f46dfb49 100644
--- a/pkgs/by-name/qh/qhexedit2/package.nix
+++ b/pkgs/by-name/qh/qhexedit2/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchFromGitHub,
   qt6,
   nix-update-script,
diff --git a/pkgs/by-name/ra/raze/package.nix b/pkgs/by-name/ra/raze/package.nix
index ba5c46242ebb..70f394550da9 100644
--- a/pkgs/by-name/ra/raze/package.nix
+++ b/pkgs/by-name/ra/raze/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   ninja,
   SDL2,
diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index 53c5fe6f8235..1e761fe80619 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 60fc441ae999..4411ebb39edc 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -6,7 +6,6 @@
   cppunit,
   curl,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   libtool,
   libtorrent,
diff --git a/pkgs/by-name/rt/rtz/package.nix b/pkgs/by-name/rt/rtz/package.nix
index d48fa2dadd62..d40eb7ef55a9 100644
--- a/pkgs/by-name/rt/rtz/package.nix
+++ b/pkgs/by-name/rt/rtz/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchurl,
   pkg-config,
   bzip2,
   openssl,
diff --git a/pkgs/by-name/se/setbfree/package.nix b/pkgs/by-name/se/setbfree/package.nix
index 27b92a83b0c1..7fcde202ab9f 100644
--- a/pkgs/by-name/se/setbfree/package.nix
+++ b/pkgs/by-name/se/setbfree/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   alsa-lib,
   freetype,
   ftgl,
diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
index a3bc4d4bdbc6..2e4ee18646d7 100644
--- a/pkgs/by-name/si/simg2img/package.nix
+++ b/pkgs/by-name/si/simg2img/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   zlib,
 }:
 
diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index dcafc6abe9cb..306e4015ccb4 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -1,4 +1,4 @@
-{ lib, clangStdenv, fetchFromGitHub, fetchpatch, libxml2, openssl
+{ lib, clangStdenv, fetchFromGitHub, libxml2, openssl
 , openldap, mariadb, libmysqlclient, libpq
 , gnustep-make
 , gnustep-base
diff --git a/pkgs/by-name/ss/ssh-mitm/package.nix b/pkgs/by-name/ss/ssh-mitm/package.nix
index e81ccaea79f3..49185aa82bee 100644
--- a/pkgs/by-name/ss/ssh-mitm/package.nix
+++ b/pkgs/by-name/ss/ssh-mitm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   python3,
 }:
diff --git a/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix b/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
index 507bc7cc0aa4..4168b8b1d828 100644
--- a/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
+++ b/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  fetchpatch,
 }:
 buildGoModule rec {
   pname = "ssm-session-manager-plugin";
diff --git a/pkgs/by-name/st/streamdeck-ui/package.nix b/pkgs/by-name/st/streamdeck-ui/package.nix
index c739ffa83e0b..4400537bf7f1 100644
--- a/pkgs/by-name/st/streamdeck-ui/package.nix
+++ b/pkgs/by-name/st/streamdeck-ui/package.nix
@@ -1,7 +1,6 @@
 {
   copyDesktopItems,
   fetchFromGitHub,
-  fetchPypi,
   lib,
   makeDesktopItem,
   python3Packages,
diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index 61103a169eca..3b6c0124de16 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchDebianPatch,
   cmake,
   gfortran,
   blas,
diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index fab6e546392b..1aecaf42d476 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   libtasn1,
diff --git a/pkgs/by-name/sy/syncterm/package.nix b/pkgs/by-name/sy/syncterm/package.nix
index 56d9c232aa05..8a8e27fc7a28 100644
--- a/pkgs/by-name/sy/syncterm/package.nix
+++ b/pkgs/by-name/sy/syncterm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   pkg-config,
   perl,
   unzip,
diff --git a/pkgs/by-name/sy/system76-wallpapers/package.nix b/pkgs/by-name/sy/system76-wallpapers/package.nix
index 59ec7e3b6833..f318bb351622 100644
--- a/pkgs/by-name/sy/system76-wallpapers/package.nix
+++ b/pkgs/by-name/sy/system76-wallpapers/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
   imagemagick,
   nix-update-script,
 }:
diff --git a/pkgs/by-name/ta/taglib_extras/package.nix b/pkgs/by-name/ta/taglib_extras/package.nix
index 03af392d0c0d..cd4590c09acb 100644
--- a/pkgs/by-name/ta/taglib_extras/package.nix
+++ b/pkgs/by-name/ta/taglib_extras/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   cmake,
   taglib,
   zlib,
diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index 99c0403e3523..983a27538ad6 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   bison,
   libevent,
diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
index 1bcab02e9dbd..93aa532da563 100644
--- a/pkgs/by-name/to/tomato-c/package.nix
+++ b/pkgs/by-name/to/tomato-c/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   libnotify,
   makeWrapper,
   mpv,
diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
index 0dc24850b9ae..6bae7389f623 100644
--- a/pkgs/by-name/un/unblob/package.nix
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchpatch,
   python3,
   fetchFromGitHub,
   gitUpdater,
diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index 308a4d9a3fdd..b973bb1be339 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 49b634cee033..947c04a39899 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -1,6 +1,5 @@
 { stdenv
 , buildFHSEnv
-, fetchurl
 , fetchzip
 , lib
 , zlib
diff --git a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
index a277b2c63fa8..08cc3f55ecde 100644
--- a/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-pcsc-relay/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   pkg-config,
   libtool,
   autoreconfHook,
diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 10747072d67e..d61f4caffefa 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libX11,
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
index b82f974738e6..7fbe017161a5 100644
--- a/pkgs/by-name/wa/warp/package.nix
+++ b/pkgs/by-name/wa/warp/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch2,
   appstream-glib,
   cargo,
   desktop-file-utils,
diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 86c09d82954b..1363d081c2d4 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   fetchFromGitLab,
-  fetchFromGitHub,
   runCommand,
   writeText,
   # docs deps
diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
index 31366ae745c1..b26d37d54a89 100644
--- a/pkgs/desktops/lomiri/applications/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri/default.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  fetchpatch2,
   gitUpdater,
   linkFarm,
   replaceVars,
@@ -58,7 +57,6 @@
   qtsvg,
   wrapGAppsHook3,
   wrapQtAppsHook,
-  xwayland,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
index 5ae4396f939d..1abb9dae0b72 100644
--- a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  fetchpatch,
   gitUpdater,
   nixosTests,
   testers,
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 30923aa65d34..d6b92ecdb547 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -2,7 +2,6 @@
   clangStdenv,
   lib,
   fetchurl,
-  fetchpatch,
   dotnetCorePackages,
   jq,
   curl,
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 59c892923c17..d08d49085a8a 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, targetPackages, fetchurl, fetchpatch, fetchFromGitHub, noSysDirs
+{ lib, stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
 , langC ? true, langCC ? true, langFortran ? false
 , langAda ? false
 , langObjC ? stdenv.targetPlatform.isDarwin
diff --git a/pkgs/development/coq-modules/smtcoq/default.nix b/pkgs/development/coq-modules/smtcoq/default.nix
index 10651b47a179..e91368462e79 100644
--- a/pkgs/development/coq-modules/smtcoq/default.nix
+++ b/pkgs/development/coq-modules/smtcoq/default.nix
@@ -3,9 +3,7 @@
   pkgs,
   mkCoqDerivation,
   coq,
-  veriT,
   zchaff,
-  fetchurl,
   cvc5,
   stdlib,
   version ? null,
diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index 09f11e5a9c5c..4909ab3e4891 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch2
 , zlib
 , lzo
 , libtasn1
diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 51fc2b168d93..c80c40b1d3f4 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchFromGitHub,
   fetchpatch,
   rustPlatform,
   meson,
diff --git a/pkgs/development/libraries/kompute/default.nix b/pkgs/development/libraries/kompute/default.nix
index cd273aa1cb14..6bed23f4eb94 100644
--- a/pkgs/development/libraries/kompute/default.nix
+++ b/pkgs/development/libraries/kompute/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   vulkan-headers,
   vulkan-loader,
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index 1a458523632e..de57c2178568 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -3,7 +3,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   bison,
   flex,
   libxml2,
diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
index b5283e40a458..e30e14e4b031 100644
--- a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
+++ b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   zlib,
   eigen,
diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
index a198a7a36f6b..ba8d0f828f07 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
@@ -1,7 +1,5 @@
 {
-  lib,
   buildDunePackage,
-  fetchFromGitHub,
   cmdliner,
   odoc,
   ocamlformat-mlx-lib,
diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 4d7c7b982e43..e6a617d1aed2 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -1,7 +1,6 @@
 {
   buildPecl,
   lib,
-  fetchpatch,
   pcre2,
   fetchFromGitHub,
 }:
diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 4997be05f740..fdd82a08d75d 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchpatch,
   callPackage,
   php,
   unzip,
diff --git a/pkgs/development/python-modules/aiojobs/default.nix b/pkgs/development/python-modules/aiojobs/default.nix
index 1cc7d77c0bb0..b2ec1b5e8dbc 100644
--- a/pkgs/development/python-modules/aiojobs/default.nix
+++ b/pkgs/development/python-modules/aiojobs/default.nix
@@ -4,7 +4,6 @@
   async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytest-aiohttp,
   pytest-cov-stub,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 64b18dada192..8ea485bfbce0 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
   pythonOlder,
 
   # build-system
diff --git a/pkgs/development/python-modules/ancp-bids/default.nix b/pkgs/development/python-modules/ancp-bids/default.nix
index 751704006be0..9986634140ff 100644
--- a/pkgs/development/python-modules/ancp-bids/default.nix
+++ b/pkgs/development/python-modules/ancp-bids/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pythonOlder,
   pytestCheckHook,
   setuptools,
diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
index 1be5e674d1e6..f3c0dc0e6ba4 100644
--- a/pkgs/development/python-modules/aplpy/default.nix
+++ b/pkgs/development/python-modules/aplpy/default.nix
@@ -2,7 +2,6 @@
   lib,
   astropy,
   buildPythonPackage,
-  fetchpatch,
   fetchPypi,
   matplotlib,
   numpy,
@@ -11,7 +10,6 @@
   pyregion,
   pytest-astropy,
   pytestCheckHook,
-  pythonOlder,
   reproject,
   scikit-image,
   setuptools,
diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
index fa08a3b19337..4ce475393af9 100644
--- a/pkgs/development/python-modules/brian2/default.nix
+++ b/pkgs/development/python-modules/brian2/default.nix
@@ -14,7 +14,6 @@
   setuptools-scm,
   python,
   scipy,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 104adf729968..9b40977a9213 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   cython,
-  fetchpatch,
   fetchPypi,
   fontconfig,
   gdal,
diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index f674120157ea..a0503df66dc0 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -11,7 +11,6 @@
   iverilog,
   ghdl,
   stdenv,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
index bb5b3a39b7e6..85a6699175e2 100644
--- a/pkgs/development/python-modules/crate/default.nix
+++ b/pkgs/development/python-modules/crate/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  fetchpatch,
   dask,
   urllib3,
   geojson,
diff --git a/pkgs/development/python-modules/fontparts/default.nix b/pkgs/development/python-modules/fontparts/default.nix
index 8bb31468b749..de4ab03b5086 100644
--- a/pkgs/development/python-modules/fontparts/default.nix
+++ b/pkgs/development/python-modules/fontparts/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
   pythonOlder,
 
   # build-system
diff --git a/pkgs/development/python-modules/glances-api/default.nix b/pkgs/development/python-modules/glances-api/default.nix
index 3a87359836e7..30bb095b24fd 100644
--- a/pkgs/development/python-modules/glances-api/default.nix
+++ b/pkgs/development/python-modules/glances-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   httpx,
   poetry-core,
   pytest-asyncio,
diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
index 203f98503f62..4876fdaa51c7 100644
--- a/pkgs/development/python-modules/hcs-utils/default.nix
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   pytestCheckHook,
   pythonOlder,
   setuptools,
diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index ed95dce85e58..f2a30d00d3e8 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitea,
   replaceVars,
-  fetchpatch,
   colord,
   setuptools,
   pikepdf,
diff --git a/pkgs/development/python-modules/ipwhois/default.nix b/pkgs/development/python-modules/ipwhois/default.nix
index 633ac2cd7272..c538720db57f 100644
--- a/pkgs/development/python-modules/ipwhois/default.nix
+++ b/pkgs/development/python-modules/ipwhois/default.nix
@@ -5,7 +5,6 @@
   defusedxml,
   dnspython,
   fetchFromGitHub,
-  fetchpatch,
   iana-etc,
   libredirect,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
index aa7329649ce5..1f617718cf77 100644
--- a/pkgs/development/python-modules/libmambapy/default.nix
+++ b/pkgs/development/python-modules/libmambapy/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchFromGitHub,
   pythonPackages,
   buildPythonPackage,
   cmake,
diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
index bb0a263ecdc6..c5d90b4d8909 100644
--- a/pkgs/development/python-modules/liquidctl/default.nix
+++ b/pkgs/development/python-modules/liquidctl/default.nix
@@ -16,7 +16,6 @@
   colorlog,
   crcmod,
   pillow,
-  fetchpatch,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
index 4d899689a763..896e36527058 100644
--- a/pkgs/development/python-modules/ml-collections/default.nix
+++ b/pkgs/development/python-modules/ml-collections/default.nix
@@ -3,11 +3,9 @@
   buildPythonPackage,
   contextlib2,
   fetchFromGitHub,
-  fetchurl,
   lib,
   pyyaml,
   six,
-  setuptools,
   flit-core,
   pytestCheckHook,
   pytest-xdist,
diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index 5c6d7455c2bb..e36ca37f3342 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pythonOlder,
   ninja,
   numpy,
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
index 097cddf590bf..763601527662 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-grpc/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchpatch2,
   pythonOlder,
   hatchling,
   opentelemetry-api,
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
index 7c86cb48876f..db41c4fd56f8 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
@@ -1,7 +1,5 @@
 {
-  lib,
   buildPythonPackage,
-  fetchFromGitHub,
   hatchling,
   opentelemetry-api,
   opentelemetry-instrumentation,
diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
index 09b810b3b46b..585c9ed93419 100644
--- a/pkgs/development/python-modules/pgpy/default.nix
+++ b/pkgs/development/python-modules/pgpy/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   setuptools,
   pyasn1,
-  fetchpatch,
   cryptography,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/pocketsphinx/default.nix b/pkgs/development/python-modules/pocketsphinx/default.nix
index 16a173efc62d..770d86aa53ca 100644
--- a/pkgs/development/python-modules/pocketsphinx/default.nix
+++ b/pkgs/development/python-modules/pocketsphinx/default.nix
@@ -1,16 +1,13 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   cmake,
   cython,
-  fetchFromGitHub,
   memory-profiler,
   ninja,
   pathspec,
   pocketsphinx,
   pytestCheckHook,
-  scikit-build,
   scikit-build-core,
   sounddevice,
 }:
diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 24456e08cea4..f91ae224f442 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pythonOlder,
 
   # build-system
diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 9195a710bf01..541a992b4812 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   cmake,
   cups,
   ninja,
diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index a03d57afd1c6..18cd8884ee1f 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   runCommand,
 
   # build-system
diff --git a/pkgs/development/python-modules/pythran/default.nix b/pkgs/development/python-modules/pythran/default.nix
index 9f041f3374cf..bd88addc6148 100644
--- a/pkgs/development/python-modules/pythran/default.nix
+++ b/pkgs/development/python-modules/pythran/default.nix
@@ -3,7 +3,6 @@
   python,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   replaceVars,
 
   # build-system
diff --git a/pkgs/development/python-modules/radio-beam/default.nix b/pkgs/development/python-modules/radio-beam/default.nix
index 0c5d68ef7f8e..54e8fb62bde7 100644
--- a/pkgs/development/python-modules/radio-beam/default.nix
+++ b/pkgs/development/python-modules/radio-beam/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchPypi,
-  fetchpatch2,
   buildPythonPackage,
   setuptools-scm,
   astropy,
diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index 937d3308eb92..da27d333ad6d 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   pythonOlder,
 
diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index 019a86f9a05e..c4289fece556 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   cachecontrol,
   fetchFromGitHub,
-  fetchpatch,
   importlib-resources,
   mistune,
   mypy,
diff --git a/pkgs/development/python-modules/spake2/default.nix b/pkgs/development/python-modules/spake2/default.nix
index 1546c7572e07..75fa2bfed15b 100644
--- a/pkgs/development/python-modules/spake2/default.nix
+++ b/pkgs/development/python-modules/spake2/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   setuptools,
   cryptography,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 4088e7cc448f..707b5619d9d0 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  fetchPypi,
   gitpython,
   importlib-metadata,
   jinja2,
diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
index 814ad9f7ecfe..9c747eaa2e8d 100644
--- a/pkgs/development/python-modules/symspellpy/default.nix
+++ b/pkgs/development/python-modules/symspellpy/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   pythonOlder,
 
diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
index bc33c993bffa..ba4443f07d77 100644
--- a/pkgs/development/python-modules/trainer/default.nix
+++ b/pkgs/development/python-modules/trainer/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-
   hatchling,
 
   coqpit,
diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index e2932c101665..016025ca3f84 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
-  fetchpatch2,
   setuptools,
 }:
 
diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index d0c7a04aefea..943dc8b5018b 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -7,7 +7,6 @@
   cu2qu,
   defcon,
   fetchPypi,
-  fetchpatch2,
   fontmath,
   fonttools,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 22b130aea67f..2aa91ec953f7 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   numpy,
   packaging,
   pandas,
diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index 7b34f191fd60..88b3815bc0ee 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   pythonOlder,
   setuptools,
diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
index 39516d5d563d..71ac55ba5668 100644
--- a/pkgs/development/tools/build-managers/xmake/default.nix
+++ b/pkgs/development/tools/build-managers/xmake/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   CoreServices,
   nix-update-script,
 }:
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 86e84e42cb90..76558085c058 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -9,7 +9,6 @@ in
   libtool,
   bison,
   buildPackages,
-  fetchFromGitHub,
   fetchurl,
   gettext,
   lib,
diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 5c0c3f3d7279..e71956b3fa66 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchpatch2, openssl, python3, enableNpm ? true }:
+{ callPackage, openssl, python3, enableNpm ? true }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
index 41b630162dd8..58298f94c1ea 100644
--- a/pkgs/games/0ad/game.nix
+++ b/pkgs/games/0ad/game.nix
@@ -1,8 +1,6 @@
 {
   stdenv,
   lib,
-  fetchpatch,
-  fetchpatch2,
   perl,
   fetchurl,
   python3,
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index cc79728f2961..9b0b6d1f6dca 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -1,4 +1,4 @@
-{ lib, callPackage, fetchFromGitHub, fetchpatch, pkgs, wrapCDDA, attachPkgs
+{ lib, callPackage, fetchFromGitHub, pkgs, attachPkgs
 , tiles ? true
 , debug ? false
 , useXdgDir ? false
diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
index 716a4787dbfc..ea8b0bf1cf0c 100644
--- a/pkgs/games/scummvm/default.nix
+++ b/pkgs/games/scummvm/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nasm,
   alsa-lib,
   curl,
diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index dc38be2f1d97..992cab85cfc3 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -5,7 +5,6 @@
   makeScopeWithSplicing',
   generateSplicesForMkScope,
   buildPackages,
-  fetchcvs,
 }:
 
 let
diff --git a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/package.nix
index 9d8cd9be2e53..f12c88ef2a64 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/shell_cmds/package.nix
@@ -3,7 +3,6 @@
   apple-sdk,
   bison,
   clang,
-  fetchurl,
   libedit,
   libresolv,
   libsbuf,
diff --git a/pkgs/os-specific/darwin/apple-source-releases/top/package.nix b/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
index ee48e7c444a9..73977d799b5e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
@@ -1,6 +1,5 @@
 {
   apple-sdk,
-  fetchpatch2,
   libutil,
   mkAppleDerivation,
   ncurses,
diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index b3c38b7da971..47f13f70732f 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -1,7 +1,5 @@
 {
-  lib,
   stdenv,
-  fetchFromGitHub,
   kernel,
   libajantv2,
 }:
diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
index 2f4cb169c338..18dc3ddfc7bf 100644
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ b/pkgs/os-specific/linux/kernel/perf/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   kernel,
   kernelModuleMakeFlags,
   elfutils,
diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
index 0f2c1f462051..74a179d8b2d3 100644
--- a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
+++ b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
@@ -5,8 +5,6 @@
   qtbase,
   qtscxml,
   cmake,
-  asciidoc,
-  docbook_xsl,
   json_c,
   mesa_glu,
   libglut,
@@ -17,7 +15,6 @@
   freefont_ttf,
   wrapQtAppsHook,
   qtwayland,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index fb7db4d3d4ba..e1abf143bcc9 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   kernel,
   lib,
 }:
diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index ee920dedf580..5da05d3513ca 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -3,7 +3,6 @@
   kernel ? null,
   stdenv,
   nixosTests,
-  fetchpatch,
   ...
 }@args:
 
diff --git a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
index bf05673a5493..e4c12f676d07 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_bigm.nix
@@ -1,8 +1,6 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
-  fetchpatch,
   postgresql,
   buildPostgresqlExtension,
 }:
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 3f981637253c..88cd8bbc70a9 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -4,7 +4,6 @@
   boehmgc,
   callPackage,
   fetchFromGitHub,
-  fetchpatch,
   rustPlatform,
   Security,
 
