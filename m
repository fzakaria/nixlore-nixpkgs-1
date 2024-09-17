From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove unused inputs
Date: Tue, 17 Sep 2024 23:01:03 +0000
Message-ID: <342672.patch.8c8c27bb19bf@nixpkgs.nixlore.dev>
In-Reply-To: <342672@nixpkgs.nixlore.dev>
References: <342672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342672/commits/8c8c27bb19bf718ee1f2ac8ecdd45db710739070
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mbrola/voices.nix                 | 1 -
 pkgs/applications/blockchains/monero-cli/default.nix      | 1 -
 pkgs/applications/editors/emacs/make-emacs.nix            | 1 -
 .../editors/jupyter-kernels/xeus-cling/default.nix        | 5 -----
 pkgs/applications/editors/neovim/wrapper.nix              | 2 --
 pkgs/applications/misc/sweethome3d/default.nix            | 1 -
 pkgs/applications/networking/browsers/floorp/default.nix  | 2 --
 .../applications/networking/browsers/ladybird/default.nix | 1 -
 pkgs/applications/networking/cluster/hadoop/default.nix   | 1 -
 pkgs/applications/networking/cluster/spark/default.nix    | 2 --
 pkgs/applications/science/electronics/kicad/libraries.nix | 1 -
 pkgs/applications/science/misc/snakemake/default.nix      | 2 --
 .../system/coolercontrol/coolercontrol-gui.nix            | 1 -
 pkgs/applications/system/coolercontrol/coolercontrold.nix | 1 -
 pkgs/applications/video/mpv/scripts/mpv-notify-send.nix   | 1 -
 pkgs/by-name/an/antares/package.nix                       | 1 -
 pkgs/by-name/ar/art/package.nix                           | 1 -
 pkgs/by-name/br/brainflow/package.nix                     | 1 -
 pkgs/by-name/ci/cinnamon-common/package.nix               | 1 -
 pkgs/by-name/ci/cinnamon-control-center/package.nix       | 1 -
 pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix  | 1 -
 pkgs/by-name/ci/cinnamon-session/package.nix              | 1 -
 pkgs/by-name/co/composefs/package.nix                     | 2 --
 pkgs/by-name/de/densify/package.nix                       | 1 -
 pkgs/by-name/gn/gnome-panel/wrapper.nix                   | 1 -
 pkgs/by-name/gn/gnome-settings-daemon/43/default.nix      | 1 -
 pkgs/by-name/ha/handbrake/package.nix                     | 1 -
 pkgs/by-name/kr/krun/package.nix                          | 1 -
 pkgs/by-name/le/ledger-autosync/package.nix               | 1 -
 pkgs/by-name/li/libresample/package.nix                   | 1 -
 pkgs/by-name/li/lime3ds/package.nix                       | 1 -
 pkgs/by-name/mu/mutter/43/default.nix                     | 1 -
 pkgs/by-name/ne/nexusmods-app/package.nix                 | 1 -
 pkgs/by-name/pe/peertube-viewer/package.nix               | 1 -
 pkgs/by-name/sb/sby/package.nix                           | 1 -
 pkgs/by-name/sy/syndicate_utils/package.nix               | 1 -
 pkgs/by-name/te/termpaint/package.nix                     | 1 -
 pkgs/by-name/un/unhide-gui/package.nix                    | 1 -
 pkgs/by-name/xr/xreader/package.nix                       | 1 -
 pkgs/by-name/xw/xwiimote/package.nix                      | 1 -
 pkgs/by-name/yt/yt-dlg/package.nix                        | 1 -
 pkgs/by-name/zi/zitadel/console.nix                       | 2 --
 pkgs/data/misc/shared-mime-info/default.nix               | 1 -
 pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix | 5 -----
 pkgs/desktops/deepin/apps/deepin-music/default.nix        | 1 -
 pkgs/desktops/deepin/apps/deepin-reader/default.nix       | 1 -
 pkgs/desktops/deepin/core/dde-appearance/default.nix      | 1 -
 pkgs/desktops/deepin/core/dde-grand-search/default.nix    | 1 -
 .../deepin/core/dde-gsettings-schemas/default.nix         | 1 -
 pkgs/desktops/deepin/default.nix                          | 1 -
 pkgs/desktops/deepin/go-package/dde-daemon/default.nix    | 3 ---
 .../deepin/library/deepin-ocr-plugin-manager/default.nix  | 1 -
 .../deepin/library/qt6platform-plugins/default.nix        | 1 -
 pkgs/desktops/enlightenment/efl/default.nix               | 1 -
 pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix          | 1 -
 .../lomiri/applications/lomiri-docviewer-app/default.nix  | 1 -
 pkgs/desktops/lomiri/data/lomiri-session/default.nix      | 1 -
 .../wingpanel-indicators/applications-menu/default.nix    | 1 -
 .../desktop/wingpanel-indicators/datetime/default.nix     | 1 -
 .../desktop/wingpanel-indicators/network/default.nix      | 1 -
 pkgs/development/interpreters/lua-5/hooks/default.nix     | 1 -
 pkgs/development/libraries/physics/cernlib/default.nix    | 1 -
 .../development/python-modules/ahocorasick-rs/default.nix | 1 -
 pkgs/development/python-modules/cffi/default.nix          | 2 --
 pkgs/development/python-modules/ctypesgen/default.nix     | 1 -
 .../python-modules/django-payments/default.nix            | 1 -
 pkgs/development/python-modules/fenics/default.nix        | 1 -
 pkgs/development/python-modules/fickling/default.nix      | 2 --
 .../python-modules/langchain-mongodb/default.nix          | 6 ------
 .../python-modules/opentelemetry-api/default.nix          | 1 -
 .../python-modules/opentelemetry-sdk/default.nix          | 1 -
 pkgs/development/python-modules/py-libzfs/default.nix     | 1 -
 pkgs/development/python-modules/pygmars/default.nix       | 1 -
 pkgs/development/python-modules/pylama/default.nix        | 1 -
 .../python-modules/python-datemath/default.nix            | 1 -
 pkgs/development/python-modules/pyzx/default.nix          | 1 -
 pkgs/development/python-modules/saneyaml/default.nix      | 1 -
 pkgs/development/python-modules/scikit-image/default.nix  | 1 -
 .../snakemake-storage-plugin-fs/default.nix               | 1 -
 pkgs/development/python-modules/spacy/default.nix         | 1 -
 pkgs/development/python-modules/textx/default.nix         | 8 --------
 pkgs/development/python-modules/thinc/default.nix         | 1 -
 pkgs/development/python-modules/xnd/default.nix           | 1 -
 pkgs/games/7kaa/default.nix                               | 1 -
 pkgs/games/cgoban/default.nix                             | 1 -
 pkgs/games/crossfire/crossfire-server.nix                 | 1 -
 pkgs/games/runescape-launcher/default.nix                 | 1 -
 pkgs/kde/third-party/applet-window-buttons6/default.nix   | 1 -
 pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix   | 1 -
 pkgs/misc/ite-backlight/default.nix                       | 1 -
 pkgs/servers/akkoma/default.nix                           | 1 -
 pkgs/servers/hbase/default.nix                            | 1 -
 pkgs/servers/http/angie/console-light.nix                 | 1 -
 pkgs/servers/http/trafficserver/default.nix               | 2 --
 pkgs/servers/mail/opensmtpd/default.nix                   | 1 -
 pkgs/servers/matrix-hebbot/default.nix                    | 1 -
 pkgs/servers/sql/postgresql/ext/pg_repack.nix             | 2 --
 pkgs/servers/sql/postgresql/ext/repmgr.nix                | 3 ---
 pkgs/servers/web-apps/hedgedoc/default.nix                | 1 -
 pkgs/tools/audio/beets/default.nix                        | 2 --
 pkgs/tools/backup/borgmatic/default.nix                   | 1 -
 pkgs/tools/compression/gzip/default.nix                   | 1 -
 pkgs/tools/filesystems/dwarfs/default.nix                 | 1 -
 pkgs/tools/misc/gummy/default.nix                         | 1 -
 pkgs/tools/misc/lorri/runtime.nix                         | 1 -
 pkgs/tools/misc/ostree/default.nix                        | 2 --
 pkgs/tools/networking/mozillavpn/default.nix              | 1 -
 pkgs/tools/networking/narrowlink/default.nix              | 2 --
 pkgs/tools/networking/ntopng/default.nix                  | 1 -
 pkgs/tools/networking/xrootd/fetchxrd.nix                 | 1 -
 pkgs/tools/nix/nixci/default.nix                          | 1 -
 pkgs/tools/package-management/ciel/default.nix            | 1 -
 112 files changed, 149 deletions(-)

diff --git a/pkgs/applications/audio/mbrola/voices.nix b/pkgs/applications/audio/mbrola/voices.nix
index 4244a9b62ae9..df4521acd609 100644
--- a/pkgs/applications/audio/mbrola/voices.nix
+++ b/pkgs/applications/audio/mbrola/voices.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  unstableGitUpdater,
   mbrola,
   languages ? [ ],
 }:
diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
index 7a1069357278..7cb476ce4edf 100644
--- a/pkgs/applications/blockchains/monero-cli/default.nix
+++ b/pkgs/applications/blockchains/monero-cli/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  ninja,
   pkg-config,
   boost,
   libsodium,
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f995b073d377..dbfcebe01c59 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -31,7 +31,6 @@
 , jansson
 , libXaw
 , libXcursor
-, libXft
 , libXi
 , libXpm
 , libgccjit
diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
index 943a7e49e9cd..4158fc3dff0a 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
@@ -1,11 +1,6 @@
 { callPackage
-, clangStdenv
 , cling
 , fetchurl
-, lib
-, llvmPackages_13
-, makeWrapper
-, runCommand
 , stdenv
 }:
 
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 02d6ad85b367..8b31ed0a2a38 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -2,10 +2,8 @@
 , writeText
 , nodePackages
 , python3
-, python3Packages
 , callPackage
 , neovimUtils
-, vimUtils
 , perl
 , lndir
 }:
diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
index 4745a942304a..c441ca300858 100644
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -12,7 +12,6 @@
 , p7zip
 , autoPatchelfHook
 , libXxf86vm
-, unzip
 , libGL
 }:
 
diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 2cbd81d7ab57..c0fb48dc83ca 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -2,10 +2,8 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   buildMozillaMach,
   nixosTests,
-  python311,
 }:
 
 (
diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index 15ed027ded35..be22339417bd 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -12,7 +12,6 @@
 , pkg-config
 , libavif
 , libjxl
-, libtiff
 , libwebp
 , libxcrypt
 , python3
diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index d9f20411a5a0..91727d4f5801 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -15,7 +15,6 @@
 , zlib
 , zstd
 , openssl
-, glibc
 , nixosTests
 , sparkSupport ? true
 , spark
diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index f717ec92267f..86e98c3a419d 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -2,9 +2,7 @@
 , stdenv
 , fetchzip
 , makeWrapper
-, jdk8
 , python3
-, coreutils
 , hadoop
 , RSupport ? true
 , R
diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
index 327f77d1c42f..4a3e40a3166d 100644
--- a/pkgs/applications/science/electronics/kicad/libraries.nix
+++ b/pkgs/applications/science/electronics/kicad/libraries.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , cmake
-, gettext
 , libSrc
 , stepreduce
 , parallel
diff --git a/pkgs/applications/science/misc/snakemake/default.nix b/pkgs/applications/science/misc/snakemake/default.nix
index 68204d0fa41d..07cc2ceaedcc 100644
--- a/pkgs/applications/science/misc/snakemake/default.nix
+++ b/pkgs/applications/science/misc/snakemake/default.nix
@@ -1,8 +1,6 @@
 { lib
 , fetchPypi
-, fetchpatch
 , python3
-, runtimeShell
 , stress
 }:
 
diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
index 25f62fad9bbf..cb3e0c22835e 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
@@ -1,5 +1,4 @@
 { lib
-, buildNpmPackage
 , rustPlatform
 , dbus
 , freetype
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index 40db1cebacec..16e55a8c21f2 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -1,5 +1,4 @@
 { rustPlatform
-, buildNpmPackage
 , testers
 , libdrm
 , coolercontrol
diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
index 0a00b04c7192..fa148c3cde2a 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
@@ -2,7 +2,6 @@
   lib,
   buildLua,
   fetchFromGitHub,
-  fetchpatch,
   unstableGitUpdater,
   libnotify,
 }:
diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index fae2010e20a6..c433cab7ebcc 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -4,7 +4,6 @@
   buildNpmPackage,
   electron,
   nodejs,
-  fetchpatch,
 }:
 
 buildNpmPackage rec {
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 67f9032faebb..1693b2eab304 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -4,7 +4,6 @@
 , cmake
 , pkg-config
 , wrapGAppsHook3
-, makeWrapper
 , pixman
 , libpthreadstubs
 , gtkmm3
diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
index a347712c057b..e2c6726696f1 100644
--- a/pkgs/by-name/br/brainflow/package.nix
+++ b/pkgs/by-name/br/brainflow/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   bluez,
   cmake,
   dbus,
diff --git a/pkgs/by-name/ci/cinnamon-common/package.nix b/pkgs/by-name/ci/cinnamon-common/package.nix
index ae9f77416a1d..cb37c0a8dc36 100644
--- a/pkgs/by-name/ci/cinnamon-common/package.nix
+++ b/pkgs/by-name/ci/cinnamon-common/package.nix
@@ -18,7 +18,6 @@
 , gtk3
 , intltool
 , json-glib
-, callPackage
 , libstartup_notification
 , libXtst
 , libXdamage
diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
index b5a98a9090b9..2c9308f15a92 100644
--- a/pkgs/by-name/ci/cinnamon-control-center/package.nix
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -18,7 +18,6 @@
 , networkmanager
 , libgudev
 , libwacom
-, gnome
 , wrapGAppsHook3
 , tzdata
 , glibc
diff --git a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
index 7234d00d9c06..0969fb112339 100644
--- a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
+++ b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
@@ -1,6 +1,5 @@
 { lib
 , runCommand
-, nixos-artwork
 , glib
 , gnome-terminal
 , gtk3
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 79dd3e555d83..790e0cfe6efc 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -8,7 +8,6 @@
 , gtk3
 , libcanberra
 , libxslt
-, makeWrapper
 , meson
 , ninja
 , pkg-config
diff --git a/pkgs/by-name/co/composefs/package.nix b/pkgs/by-name/co/composefs/package.nix
index 80b832a56174..35d114e8954a 100644
--- a/pkgs/by-name/co/composefs/package.nix
+++ b/pkgs/by-name/co/composefs/package.nix
@@ -1,8 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
-
 , meson
 , ninja
 , go-md2man
diff --git a/pkgs/by-name/de/densify/package.nix b/pkgs/by-name/de/densify/package.nix
index 0b2e1c314371..b4f2797ba94b 100644
--- a/pkgs/by-name/de/densify/package.nix
+++ b/pkgs/by-name/de/densify/package.nix
@@ -2,7 +2,6 @@
   fetchFromGitHub,
   lib,
   python3Packages,
-  python3,
   gtk3,
   gobject-introspection,
   wrapGAppsHook3,
diff --git a/pkgs/by-name/gn/gnome-panel/wrapper.nix b/pkgs/by-name/gn/gnome-panel/wrapper.nix
index b52bab969403..9fb6d3c2d1dd 100644
--- a/pkgs/by-name/gn/gnome-panel/wrapper.nix
+++ b/pkgs/by-name/gn/gnome-panel/wrapper.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   buildEnv,
-  gnome,
   gnome-panel,
   gnome-flashback,
   xorg,
diff --git a/pkgs/by-name/gn/gnome-settings-daemon/43/default.nix b/pkgs/by-name/gn/gnome-settings-daemon/43/default.nix
index 2643d0f9a904..23d0a8eaa720 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/43/default.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/43/default.nix
@@ -7,7 +7,6 @@
   meson,
   ninja,
   pkg-config,
-  gnome,
   perl,
   gettext,
   gtk3,
diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 50c487a46683..c24cee4960f9 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -11,7 +11,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   # For tests
   testers,
   runCommand,
diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
index d851203a30fd..430916abaa5a 100644
--- a/pkgs/by-name/kr/krun/package.nix
+++ b/pkgs/by-name/kr/krun/package.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , fetchpatch
 , rustPlatform
-, libiconv
 , libkrun
 , makeWrapper
 , passt
diff --git a/pkgs/by-name/le/ledger-autosync/package.nix b/pkgs/by-name/le/ledger-autosync/package.nix
index 1f4e6a3413f0..16c273f75a78 100644
--- a/pkgs/by-name/le/ledger-autosync/package.nix
+++ b/pkgs/by-name/le/ledger-autosync/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch2,
   ledger,
   hledger,
 }:
diff --git a/pkgs/by-name/li/libresample/package.nix b/pkgs/by-name/li/libresample/package.nix
index 66fd57edbe66..2b8f3b2cd5a3 100644
--- a/pkgs/by-name/li/libresample/package.nix
+++ b/pkgs/by-name/li/libresample/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
   meson,
   ninja,
   pkg-config,
diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
index 62c70f5b69f6..a68d69553b54 100644
--- a/pkgs/by-name/li/lime3ds/package.nix
+++ b/pkgs/by-name/li/lime3ds/package.nix
@@ -7,7 +7,6 @@
 , doxygen
 , enet
 , fetchzip
-, fetchurl
 , fmt
 , ffmpeg-headless
 , gamemode
diff --git a/pkgs/by-name/mu/mutter/43/default.nix b/pkgs/by-name/mu/mutter/43/default.nix
index b79c839ec3eb..bea00d83f794 100644
--- a/pkgs/by-name/mu/mutter/43/default.nix
+++ b/pkgs/by-name/mu/mutter/43/default.nix
@@ -5,7 +5,6 @@
   fetchpatch,
   stdenv,
   pkg-config,
-  gnome,
   gettext,
   gobject-introspection,
   cairo,
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 6d07a5b93f9e..333a99b200d4 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -5,7 +5,6 @@
   desktop-file-utils,
   dotnetCorePackages,
   fetchFromGitHub,
-  fontconfig,
   lib,
   runCommand,
   pname ? "nexusmods-app",
diff --git a/pkgs/by-name/pe/peertube-viewer/package.nix b/pkgs/by-name/pe/peertube-viewer/package.nix
index 5d3583c2f73c..3981fb69f311 100644
--- a/pkgs/by-name/pe/peertube-viewer/package.nix
+++ b/pkgs/by-name/pe/peertube-viewer/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitLab,
   rustPlatform,
-  youtube-dl,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index d623f732d2d6..0390df3e0519 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -10,7 +10,6 @@
   z3,
   aiger,
   btor2tools,
-  python3Packages,
   nix-update-script,
 }:
 
diff --git a/pkgs/by-name/sy/syndicate_utils/package.nix b/pkgs/by-name/sy/syndicate_utils/package.nix
index 943b5ab4e827..ee425f44d5d7 100644
--- a/pkgs/by-name/sy/syndicate_utils/package.nix
+++ b/pkgs/by-name/sy/syndicate_utils/package.nix
@@ -5,7 +5,6 @@
   libxml2,
   libxslt,
   openssl,
-  pkg-config,
   postgresql,
   sqlite,
 }:
diff --git a/pkgs/by-name/te/termpaint/package.nix b/pkgs/by-name/te/termpaint/package.nix
index acd730dcf5bc..217d27955192 100644
--- a/pkgs/by-name/te/termpaint/package.nix
+++ b/pkgs/by-name/te/termpaint/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   meson,
   ninja,
-  cmake,
   pkg-config,
   python3,
 }:
diff --git a/pkgs/by-name/un/unhide-gui/package.nix b/pkgs/by-name/un/unhide-gui/package.nix
index 5fd01f39b503..a8c988ee6d2d 100644
--- a/pkgs/by-name/un/unhide-gui/package.nix
+++ b/pkgs/by-name/un/unhide-gui/package.nix
@@ -2,7 +2,6 @@
   fetchFromGitHub,
   lib,
   python3Packages,
-  python3,
   unhide,
 }:
 
diff --git a/pkgs/by-name/xr/xreader/package.nix b/pkgs/by-name/xr/xreader/package.nix
index c8bfafdb684d..bf1ad8410bd0 100644
--- a/pkgs/by-name/xr/xreader/package.nix
+++ b/pkgs/by-name/xr/xreader/package.nix
@@ -20,7 +20,6 @@
 , webkitgtk_4_1
 , nodePackages
 , ninja
-, gsettings-desktop-schemas
 , djvulibre
 , backends ? [ "pdf" "ps" /* "dvi" "t1lib" */ "djvu" "tiff" "pixbuf" "comics" "xps" "epub" ]
 }:
diff --git a/pkgs/by-name/xw/xwiimote/package.nix b/pkgs/by-name/xw/xwiimote/package.nix
index a17299197d27..0114dba71400 100644
--- a/pkgs/by-name/xw/xwiimote/package.nix
+++ b/pkgs/by-name/xw/xwiimote/package.nix
@@ -5,7 +5,6 @@
   ncurses,
   pkg-config,
   fetchFromGitHub,
-  bluez,
   autoreconfHook,
 }:
 
diff --git a/pkgs/by-name/yt/yt-dlg/package.nix b/pkgs/by-name/yt/yt-dlg/package.nix
index c40befc28d8e..a5ba63307be0 100644
--- a/pkgs/by-name/yt/yt-dlg/package.nix
+++ b/pkgs/by-name/yt/yt-dlg/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  fetchPypi,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "yt-dlg";
diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 5ffd0a2223ec..d73d34b8d717 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -5,8 +5,6 @@
 
 { mkYarnPackage
 , fetchYarnDeps
-, lib
-
 , grpc-gateway
 , protoc-gen-grpc-web
 , protoc-gen-js
diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
index 9e034d68241d..e5507075bcae 100644
--- a/pkgs/data/misc/shared-mime-info/default.nix
+++ b/pkgs/data/misc/shared-mime-info/default.nix
@@ -5,7 +5,6 @@
 , ninja
 , pkg-config
 , gettext
-, itstool
 , libxml2
 , glib
 , shared-mime-info
diff --git a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix b/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
index 31ce23124cd2..fa5c20c8f545 100644
--- a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
@@ -8,15 +8,10 @@
   qttools,
   wrapQtAppsHook,
   qt5platform-plugins,
-  qtbase,
   dtkwidget,
   dtkdeclarative,
   deepin-ocr-plugin-manager,
-  gio-qt,
-  udisks2-qt5,
-  image-editor,
   libraw,
-  libexif,
   freeimage,
 }:
 
diff --git a/pkgs/desktops/deepin/apps/deepin-music/default.nix b/pkgs/desktops/deepin/apps/deepin-music/default.nix
index 41555483ccd0..16dc19831085 100644
--- a/pkgs/desktops/deepin/apps/deepin-music/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-music/default.nix
@@ -18,7 +18,6 @@
   libvlc,
   taglib,
   SDL2,
-  qtbase,
   gst_all_1,
 }:
 
diff --git a/pkgs/desktops/deepin/apps/deepin-reader/default.nix b/pkgs/desktops/deepin/apps/deepin-reader/default.nix
index 2bae6bf3e778..f2ad2569b248 100644
--- a/pkgs/desktops/deepin/apps/deepin-reader/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-reader/default.nix
@@ -17,7 +17,6 @@
   libspectre,
   openjpeg,
   djvulibre,
-  qtbase,
   gtest,
 }:
 
diff --git a/pkgs/desktops/deepin/core/dde-appearance/default.nix b/pkgs/desktops/deepin/core/dde-appearance/default.nix
index 89315e2bd8a3..5a2648d690e8 100644
--- a/pkgs/desktops/deepin/core/dde-appearance/default.nix
+++ b/pkgs/desktops/deepin/core/dde-appearance/default.nix
@@ -5,7 +5,6 @@
   cmake,
   pkg-config,
   wrapQtAppsHook,
-  qtbase,
   dtkgui,
   gsettings-qt,
   gtk3,
diff --git a/pkgs/desktops/deepin/core/dde-grand-search/default.nix b/pkgs/desktops/deepin/core/dde-grand-search/default.nix
index 11f2d4d403f4..92109c2d9772 100644
--- a/pkgs/desktops/deepin/core/dde-grand-search/default.nix
+++ b/pkgs/desktops/deepin/core/dde-grand-search/default.nix
@@ -18,7 +18,6 @@
   pcre,
   lucenepp,
   boost,
-  dbus,
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix b/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
index 0581339c254f..cb6b0acded83 100644
--- a/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
+++ b/pkgs/desktops/deepin/core/dde-gsettings-schemas/default.nix
@@ -2,7 +2,6 @@
   lib,
   runCommand,
   glib,
-  gtk3,
   dde-grand-search,
   startdde,
   dde-session-shell,
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index d65299696e04..fc8137cac857 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  pkgs,
   config,
   libsForQt5,
 }:
diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/default.nix b/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
index 563057ddebf0..bbc43448b044 100644
--- a/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
+++ b/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
@@ -24,9 +24,6 @@
   tzdata,
   xkeyboard_config,
   runtimeShell,
-  xorg,
-  xdotool,
-  getconf,
   dbus,
   util-linux,
   dde-session-ui,
diff --git a/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix b/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix
index 34c7b83f818f..f5da5c8fee71 100644
--- a/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix
+++ b/pkgs/desktops/deepin/library/deepin-ocr-plugin-manager/default.nix
@@ -6,7 +6,6 @@
   cmake,
   qttools,
   wrapQtAppsHook,
-  libisoburn,
   ncnn,
   opencv,
   vulkan-headers,
diff --git a/pkgs/desktops/deepin/library/qt6platform-plugins/default.nix b/pkgs/desktops/deepin/library/qt6platform-plugins/default.nix
index 09bd21a24835..84eff44d2330 100644
--- a/pkgs/desktops/deepin/library/qt6platform-plugins/default.nix
+++ b/pkgs/desktops/deepin/library/qt6platform-plugins/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   mtdev,
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 009150c8a38f..ce6f77537863 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -44,7 +44,6 @@
 , openjpeg
 , openssl
 , poppler
-, python3Packages
 , systemd
 , udev
 , util-linux
diff --git a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
index 22359e9a5827..398e9144e244 100644
--- a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
+++ b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
@@ -1,6 +1,5 @@
 {
   runCommand,
-  pkg-config,
   gdk-pixbuf,
   lib,
   stdenv,
diff --git a/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix
index 2618553236f2..165987ef18c9 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-docviewer-app/default.nix
@@ -9,7 +9,6 @@
   cmake,
   content-hub,
   gettext,
-  libreoffice,
   libreoffice-unwrapped,
   lomiri-ui-toolkit,
   pkg-config,
diff --git a/pkgs/desktops/lomiri/data/lomiri-session/default.nix b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
index 21da8a635dcd..960fb2794c84 100644
--- a/pkgs/desktops/lomiri/data/lomiri-session/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
@@ -12,7 +12,6 @@
   lomiri,
   makeWrapper,
   pkg-config,
-  runtimeShell,
   systemd,
 }:
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
index 9da4e8c2927a..12746579c499 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
@@ -13,7 +13,6 @@
 , libgee
 , gettext
 , gtk3
-, gnome-menus
 , json-glib
 , elementary-dock
 , bamf
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
index c9e8de572ed4..a413498447ba 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
@@ -16,7 +16,6 @@
 , libhandy
 , libxml2
 , libsoup
-, libgdata
 , elementary-calendar
 }:
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/network/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/network/default.nix
index dcb30a6a2d5b..5b66bc1de6f3 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/network/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/network/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchFromGitHub
 , nix-update-script
-, substituteAll
 , pkg-config
 , meson
 , ninja
diff --git a/pkgs/development/interpreters/lua-5/hooks/default.nix b/pkgs/development/interpreters/lua-5/hooks/default.nix
index 02716568acfd..5f935626fec4 100644
--- a/pkgs/development/interpreters/lua-5/hooks/default.nix
+++ b/pkgs/development/interpreters/lua-5/hooks/default.nix
@@ -2,7 +2,6 @@
 { lua
 , lib
 , makeSetupHook
-, findutils
 , runCommand
 }:
 
diff --git a/pkgs/development/libraries/physics/cernlib/default.nix b/pkgs/development/libraries/physics/cernlib/default.nix
index e4a2f2435b97..13d1cb081249 100644
--- a/pkgs/development/libraries/physics/cernlib/default.nix
+++ b/pkgs/development/libraries/physics/cernlib/default.nix
@@ -6,7 +6,6 @@
   cmake,
   freetype,
   gfortran,
-  gnused,
   openssl,
   libnsl,
   motif,
diff --git a/pkgs/development/python-modules/ahocorasick-rs/default.nix b/pkgs/development/python-modules/ahocorasick-rs/default.nix
index aeb12385ac79..63c849e3537b 100644
--- a/pkgs/development/python-modules/ahocorasick-rs/default.nix
+++ b/pkgs/development/python-modules/ahocorasick-rs/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   rustPlatform,
-  typing-extensions,
   pytestCheckHook,
   pyahocorasick,
   hypothesis,
diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 199324d0e420..9fbbdd371f9b 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -4,13 +4,11 @@
   buildPythonPackage,
   isPyPy,
   fetchPypi,
-  fetchpatch2,
   setuptools,
   pytestCheckHook,
   libffi,
   pkg-config,
   pycparser,
-  pythonAtLeast,
 }:
 
 let
diff --git a/pkgs/development/python-modules/ctypesgen/default.nix b/pkgs/development/python-modules/ctypesgen/default.nix
index 7eea6b726717..ff7a8f7b3253 100644
--- a/pkgs/development/python-modules/ctypesgen/default.nix
+++ b/pkgs/development/python-modules/ctypesgen/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  unittestCheckHook,
   pythonOlder,
   setuptools-scm,
   setuptools,
diff --git a/pkgs/development/python-modules/django-payments/default.nix b/pkgs/development/python-modules/django-payments/default.nix
index 62e4484e4553..33824cb5b255 100644
--- a/pkgs/development/python-modules/django-payments/default.nix
+++ b/pkgs/development/python-modules/django-payments/default.nix
@@ -11,7 +11,6 @@
   requests,
   setuptools,
   setuptools-scm,
-  sphinx-rtd-theme,
   stripe,
   suds-community,
   xmltodict,
diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index a5b9902fecf8..b2750f7a7054 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -8,7 +8,6 @@
   cmake,
   doxygen,
   eigen,
-  gtest,
   hdf5,
   lapack,
   mpi,
diff --git a/pkgs/development/python-modules/fickling/default.nix b/pkgs/development/python-modules/fickling/default.nix
index a5de0d913a2c..44bb00c6bec6 100644
--- a/pkgs/development/python-modules/fickling/default.nix
+++ b/pkgs/development/python-modules/fickling/default.nix
@@ -4,9 +4,7 @@
   buildPythonPackage,
   distutils,
   fetchFromGitHub,
-  fickling,
   flit-core,
-  numpy,
   pytestCheckHook,
   pythonOlder,
   torch,
diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 9d8f59e3c771..cf99e1fdf16d 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -14,16 +14,10 @@
   freezegun,
   httpx,
   langchain,
-  lark,
-  pandas,
   pytest-asyncio,
   pytestCheckHook,
   pytest-mock,
-  pytest-socket,
-  requests-mock,
-  responses,
   syrupy,
-  toml,
 
   nix-update-script,
 }:
diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index 6fc86512d485..fdaa41d289ef 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -7,7 +7,6 @@
   hatchling,
   importlib-metadata,
   opentelemetry-test-utils,
-  setuptools,
   pytestCheckHook,
   writeScript,
 }:
diff --git a/pkgs/development/python-modules/opentelemetry-sdk/default.nix b/pkgs/development/python-modules/opentelemetry-sdk/default.nix
index cfa6e6249512..9e4b577a606e 100644
--- a/pkgs/development/python-modules/opentelemetry-sdk/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-sdk/default.nix
@@ -6,7 +6,6 @@
   opentelemetry-api,
   opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
-  setuptools,
   typing-extensions,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
index b66839c0722f..1400a066c522 100644
--- a/pkgs/development/python-modules/py-libzfs/default.nix
+++ b/pkgs/development/python-modules/py-libzfs/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
-  setuptools,
   cython_0,
   zfs,
 }:
diff --git a/pkgs/development/python-modules/pygmars/default.nix b/pkgs/development/python-modules/pygmars/default.nix
index 5536490860d1..11bd26ee9531 100644
--- a/pkgs/development/python-modules/pygmars/default.nix
+++ b/pkgs/development/python-modules/pygmars/default.nix
@@ -5,7 +5,6 @@
   pytestCheckHook,
   setuptools-scm,
   pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 221c1e936f03..112d9392d80d 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -12,7 +12,6 @@
   pyflakes,
   vulture,
   setuptools,
-  isort,
   pylint,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/python-datemath/default.nix b/pkgs/development/python-modules/python-datemath/default.nix
index f5c1306f6631..efa1e5aed576 100644
--- a/pkgs/development/python-modules/python-datemath/default.nix
+++ b/pkgs/development/python-modules/python-datemath/default.nix
@@ -3,7 +3,6 @@
   arrow,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   freezegun,
   pytestCheckHook,
   pythonOlder,
diff --git a/pkgs/development/python-modules/pyzx/default.nix b/pkgs/development/python-modules/pyzx/default.nix
index a391f26a3139..d39d2b48ef24 100644
--- a/pkgs/development/python-modules/pyzx/default.nix
+++ b/pkgs/development/python-modules/pyzx/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  pythonRelaxDepsHook,
   pytestCheckHook,
   setuptools,
   ipywidgets,
diff --git a/pkgs/development/python-modules/saneyaml/default.nix b/pkgs/development/python-modules/saneyaml/default.nix
index 1f27c46dd641..0e47b565bba7 100644
--- a/pkgs/development/python-modules/saneyaml/default.nix
+++ b/pkgs/development/python-modules/saneyaml/default.nix
@@ -6,7 +6,6 @@
   pyyaml,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
index c6ea5ba79645..369f1bf78e5c 100644
--- a/pkgs/development/python-modules/scikit-image/default.nix
+++ b/pkgs/development/python-modules/scikit-image/default.nix
@@ -27,7 +27,6 @@
   scipy,
   setuptools,
   simpleitk,
-  six,
   tifffile,
   wheel,
 }:
diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
index 64c6d4b421d2..18925b034c05 100644
--- a/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  snakemake,
   snakemake-interface-storage-plugins,
   snakemake-interface-common,
   sysrsync,
diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 51d20b3f2498..03fffb27b8a4 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  blis,
   buildPythonPackage,
   callPackage,
   catalogue,
diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index ea0f56717d52..924464439578 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -3,17 +3,9 @@
   buildPythonPackage,
   python,
   fetchFromGitHub,
-  mkdocs,
-  twine,
   arpeggio,
   click,
-  future,
-  setuptools,
   callPackage,
-  gprof2dot,
-  html5lib,
-  jinja2,
-  psutil,
   flit-core,
 }:
 
diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index b0754a32de76..d4c35796a270 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -19,7 +19,6 @@
   preshed,
   pydantic,
   pytestCheckHook,
-  python,
   pythonOlder,
   setuptools,
   srsly,
diff --git a/pkgs/development/python-modules/xnd/default.nix b/pkgs/development/python-modules/xnd/default.nix
index 72ab840f1a6a..dcf396c079e5 100644
--- a/pkgs/development/python-modules/xnd/default.nix
+++ b/pkgs/development/python-modules/xnd/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   buildPythonPackage,
   python,
   ndtypes,
diff --git a/pkgs/games/7kaa/default.nix b/pkgs/games/7kaa/default.nix
index 972e959c1ec3..e28eca772aa9 100644
--- a/pkgs/games/7kaa/default.nix
+++ b/pkgs/games/7kaa/default.nix
@@ -7,7 +7,6 @@
 , fetchurl
 , fetchFromGitHub
 , openal
-, libtool
 , enet
 , SDL2
 , curl
diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
index 5b453b728d4c..73dd262173ee 100644
--- a/pkgs/games/cgoban/default.nix
+++ b/pkgs/games/cgoban/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, writers
 , temurin-jre-bin-17
 , fetchurl
 , makeWrapper
diff --git a/pkgs/games/crossfire/crossfire-server.nix b/pkgs/games/crossfire/crossfire-server.nix
index 214fdf65451b..aab4e2c2032b 100644
--- a/pkgs/games/crossfire/crossfire-server.nix
+++ b/pkgs/games/crossfire/crossfire-server.nix
@@ -1,7 +1,6 @@
 { stdenv
 , lib
 , fetchsvn
-, autoreconfHook
 , autoconf
 , automake
 , libtool
diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
index 6bed4908f471..700003f640b0 100644
--- a/pkgs/games/runescape-launcher/default.nix
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -8,7 +8,6 @@
 , gcc-unwrapped
 , glib
 , glibc
-, gnome2
 , gtk2-x11
 , libGL
 , libpulseaudio
diff --git a/pkgs/kde/third-party/applet-window-buttons6/default.nix b/pkgs/kde/third-party/applet-window-buttons6/default.nix
index 3f157eb2f5b0..be70f8398f41 100644
--- a/pkgs/kde/third-party/applet-window-buttons6/default.nix
+++ b/pkgs/kde/third-party/applet-window-buttons6/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , extra-cmake-modules
 , kcoreaddons
diff --git a/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix
index 8ebcccbaa281..2b265498ac6d 100644
--- a/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix
+++ b/pkgs/misc/cups/drivers/mfc5890cncupswrapper/default.nix
@@ -1,5 +1,4 @@
 { lib
-, findutils
 , stdenv
 , fetchurl
 , dpkg
diff --git a/pkgs/misc/ite-backlight/default.nix b/pkgs/misc/ite-backlight/default.nix
index 376c4c409ca0..9660ad613be1 100644
--- a/pkgs/misc/ite-backlight/default.nix
+++ b/pkgs/misc/ite-backlight/default.nix
@@ -1,5 +1,4 @@
 { lib
-, pkgs
 , stdenv
 , fetchpatch
 , ninja
diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index ec69767338aa..8336cb4a9af4 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -5,7 +5,6 @@
 , fetchFromGitLab
 , cmake
 , file
-, writeText
 , nixosTests
 , ...
 }:
diff --git a/pkgs/servers/hbase/default.nix b/pkgs/servers/hbase/default.nix
index 401ebef8bd2b..93afa6d5e19f 100644
--- a/pkgs/servers/hbase/default.nix
+++ b/pkgs/servers/hbase/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchurl
 , makeWrapper
-, jdk8_headless
 , jdk11_headless
 , nixosTests
 }:
diff --git a/pkgs/servers/http/angie/console-light.nix b/pkgs/servers/http/angie/console-light.nix
index 15d035d21d82..0966e9b94a21 100644
--- a/pkgs/servers/http/angie/console-light.nix
+++ b/pkgs/servers/http/angie/console-light.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchurl
-, gzip
 , brotli
 }:
 
diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
index 927ee7246c31..59b199bd9a2a 100644
--- a/pkgs/servers/http/trafficserver/default.nix
+++ b/pkgs/servers/http/trafficserver/default.nix
@@ -10,8 +10,6 @@
 , pcre
 , perlPackages
 , python3
-, xz
-, zlib
 , catch2
 # recommended dependencies
 , withHwloc ? true
diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index c642c62be1ce..69244b86d62b 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -6,7 +6,6 @@
 , pkgconf
 , libtool
 , bison
-, libasr
 , libevent
 , zlib
 , libressl
diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index 24d1d89ecde5..ca90304ed32f 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitHub
-, pkgs
 , stdenv
 , rustPlatform
 , pkg-config
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index c265ae39ca46..b2a608a2bc39 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -1,10 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, openssl
 , postgresql
 , postgresqlTestHook
-, readline
 , testers
 , zlib
 }:
diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index e4e8c5afdb24..dd55743a43cf 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -2,9 +2,6 @@
 , stdenv
 , fetchFromGitHub
 , postgresql
-, openssl
-, zlib
-, readline
 , flex
 , curl
 , json_c
diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index 8deafe9e531a..1db614f03acb 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -6,7 +6,6 @@
 , yarn
 , makeBinaryWrapper
 , nodejs
-, node-gyp
 , python3
 , nixosTests
 }:
diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index caa160cf1764..85244c0e0b89 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -1,8 +1,6 @@
 { lib
 , callPackage
 , fetchFromGitHub
-, fetchPypi
-, fetchpatch
 , python3Packages
 }:
 /*
diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index 4fff9111bd1a..4aa4d649398c 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -4,7 +4,6 @@
   coreutils,
   enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   fetchPypi,
-  fetchpatch,
   installShellFiles,
   lib,
   python3Packages,
diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index 05539050861f..8b10fa1c98d4 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -2,7 +2,6 @@
 , fetchurl
 , makeWrapper
 , updateAutotoolsGnuConfigScriptsHook
-, xz
 , runtimeShellPackage
 }:
 
diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
index 719ccd1e23d2..50c2121997da 100644
--- a/pkgs/tools/filesystems/dwarfs/default.nix
+++ b/pkgs/tools/filesystems/dwarfs/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   stdenv,
-  substituteAll,
   bison,
   boost,
   cmake,
diff --git a/pkgs/tools/misc/gummy/default.nix b/pkgs/tools/misc/gummy/default.nix
index 8e75d2ab1a6e..e2d600d8e2ee 100644
--- a/pkgs/tools/misc/gummy/default.nix
+++ b/pkgs/tools/misc/gummy/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitea
-, substituteAll
 , testers
 , gummy
 , cmake
diff --git a/pkgs/tools/misc/lorri/runtime.nix b/pkgs/tools/misc/lorri/runtime.nix
index 96b14b26e82c..7e6883be0644 100644
--- a/pkgs/tools/misc/lorri/runtime.nix
+++ b/pkgs/tools/misc/lorri/runtime.nix
@@ -2,7 +2,6 @@
   # Plumbing tools:
   closureInfo
 , runCommand
-, writeText
 , buildEnv
 , # Actual dependencies to propagate:
   bash
diff --git a/pkgs/tools/misc/ostree/default.nix b/pkgs/tools/misc/ostree/default.nix
index cab9aba3d90c..7b9d9ac51e12 100644
--- a/pkgs/tools/misc/ostree/default.nix
+++ b/pkgs/tools/misc/ostree/default.nix
@@ -2,7 +2,6 @@
 , lib
 , fetchurl
 , fetchpatch
-, substituteAll
 , pkg-config
 , gtk-doc
 , gobject-introspection
@@ -34,7 +33,6 @@
 , libxslt
 , docbook-xsl-nons
 , docbook_xml_dtd_42
-, openssl
 , python3
 }:
 
diff --git a/pkgs/tools/networking/mozillavpn/default.nix b/pkgs/tools/networking/mozillavpn/default.nix
index 0e3d43d191e6..aa8585349da2 100644
--- a/pkgs/tools/networking/mozillavpn/default.nix
+++ b/pkgs/tools/networking/mozillavpn/default.nix
@@ -11,7 +11,6 @@
   libgpg-error,
   libsecret,
   pkg-config,
-  polkit,
   python3,
   qt5compat,
   qtbase,
diff --git a/pkgs/tools/networking/narrowlink/default.nix b/pkgs/tools/networking/narrowlink/default.nix
index 142d6a680b70..62d9bd369ee7 100644
--- a/pkgs/tools/networking/narrowlink/default.nix
+++ b/pkgs/tools/networking/narrowlink/default.nix
@@ -1,8 +1,6 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, pkg-config
-, openssl
 , stdenv
 , darwin
 }:
diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index 134c6f657547..04f5648dd317 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -5,7 +5,6 @@
   curl,
   expat,
   fetchFromGitHub,
-  fetchpatch,
   git,
   json_c,
   libcap,
diff --git a/pkgs/tools/networking/xrootd/fetchxrd.nix b/pkgs/tools/networking/xrootd/fetchxrd.nix
index 21d7a2a0386d..6d1a0958d27c 100644
--- a/pkgs/tools/networking/xrootd/fetchxrd.nix
+++ b/pkgs/tools/networking/xrootd/fetchxrd.nix
@@ -1,6 +1,5 @@
 { lib
 , runCommandLocal
-, buildPlatform
 , xrootd
 }:
 
diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
index 304c5ff8ce6a..30e23c4f63ec 100644
--- a/pkgs/tools/nix/nixci/default.nix
+++ b/pkgs/tools/nix/nixci/default.nix
@@ -2,7 +2,6 @@
 , rustPlatform
 , fetchCrate
 , fetchFromGitHub
-, libiconv
 , openssl
 , pkg-config
 , Security
diff --git a/pkgs/tools/package-management/ciel/default.nix b/pkgs/tools/package-management/ciel/default.nix
index ed1103b869b9..cb1384869557 100644
--- a/pkgs/tools/package-management/ciel/default.nix
+++ b/pkgs/tools/package-management/ciel/default.nix
@@ -2,7 +2,6 @@
 , bash
 , dbus
 , fetchFromGitHub
-, fetchpatch
 , installShellFiles
 , libgit2
 , libssh2
