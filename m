From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: nlohmann-json: global name migration
Date: Wed, 16 Oct 2024 19:45:54 +0000
Message-ID: <349122.patch.766678a86bb2@nixpkgs.nixlore.dev>
In-Reply-To: <349122@nixpkgs.nixlore.dev>
References: <349122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349122/commits/766678a86bb2a4924449253d8adbf6442b42e969
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer `-` over `_` as name separator.
---
 pkgs/applications/audio/giada/default.nix                   | 4 ++--
 pkgs/applications/misc/nwg-launchers/default.nix            | 4 ++--
 .../networking/instant-messengers/abaddon/default.nix       | 4 ++--
 pkgs/applications/networking/ktailctl/default.nix           | 4 ++--
 pkgs/applications/networking/p2p/jesec-rtorrent/default.nix | 4 ++--
 pkgs/applications/networking/p2p/lokinet/default.nix        | 4 ++--
 pkgs/applications/radio/pothos/default.nix                  | 4 ++--
 pkgs/applications/science/logic/surelog/default.nix         | 4 ++--
 pkgs/applications/science/misc/root/default.nix             | 6 +++---
 pkgs/applications/video/mkvtoolnix/default.nix              | 4 ++--
 pkgs/applications/video/obs-studio/default.nix              | 4 ++--
 .../obs-studio/plugins/advanced-scene-switcher/default.nix  | 4 ++--
 pkgs/applications/window-managers/wayfire/default.nix       | 4 ++--
 .../window-managers/wayfire/wayfire-plugins-extra.nix       | 4 ++--
 pkgs/by-name/_2/_2ship2harkinian/package.nix                | 4 ++--
 pkgs/by-name/an/ananicy-cpp/package.nix                     | 4 ++--
 pkgs/by-name/ar/arma3-unix-launcher/package.nix             | 4 ++--
 pkgs/by-name/ar/arrow-cpp/package.nix                       | 6 +++---
 pkgs/by-name/ea/easyeffects/package.nix                     | 4 ++--
 pkgs/by-name/en/envision/package.nix                        | 2 +-
 pkgs/by-name/ha/harmonia/package.nix                        | 4 ++--
 pkgs/by-name/hy/hydra/package.nix                           | 4 ++--
 pkgs/by-name/im/imhex/package.nix                           | 4 ++--
 pkgs/by-name/in/inja/package.nix                            | 4 ++--
 pkgs/by-name/ju/justbuild/package.nix                       | 4 ++--
 pkgs/by-name/ka/kazv/package.nix                            | 4 ++--
 pkgs/by-name/li/libkazv/package.nix                         | 4 ++--
 pkgs/by-name/li/libmamba/package.nix                        | 4 ++--
 pkgs/by-name/li/lime3ds/package.nix                         | 4 ++--
 pkgs/by-name/ma/manticoresearch/package.nix                 | 4 ++--
 pkgs/by-name/me/mesonlsp/package.nix                        | 4 ++--
 pkgs/by-name/mi/miracle-wm/package.nix                      | 4 ++--
 pkgs/by-name/mt/mtxclient/package.nix                       | 4 ++--
 pkgs/by-name/nh/nheko/package.nix                           | 4 ++--
 pkgs/by-name/ni/nix-inspect/package.nix                     | 4 ++--
 pkgs/by-name/ni/nix-unit/package.nix                        | 6 +++---
 pkgs/by-name/nl/nlohmann-json/package.nix                   | 2 +-
 pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix  | 4 ++--
 pkgs/by-name/op/opensplat/package.nix                       | 4 ++--
 pkgs/by-name/op/opentelemetry-cpp/package.nix               | 4 ++--
 pkgs/by-name/os/osm2pgsql/package.nix                       | 4 ++--
 pkgs/by-name/sh/shaka-packager/package.nix                  | 4 ++--
 pkgs/by-name/sq/sqlite-vss/package.nix                      | 4 ++--
 pkgs/by-name/sw/swaymux/package.nix                         | 4 ++--
 pkgs/by-name/ue/ueberzugpp/package.nix                      | 4 ++--
 pkgs/development/libraries/cpp-ipfs-http-client/default.nix | 6 +++---
 pkgs/development/libraries/cpp-jwt/default.nix              | 4 ++--
 pkgs/development/libraries/frugally-deep/default.nix        | 4 ++--
 pkgs/development/libraries/google-cloud-cpp/default.nix     | 4 ++--
 pkgs/development/libraries/kddockwidgets/default.nix        | 4 ++--
 pkgs/development/libraries/librealsense/default.nix         | 4 ++--
 pkgs/development/libraries/onnxruntime/default.nix          | 4 ++--
 pkgs/development/libraries/proj/default.nix                 | 4 ++--
 pkgs/development/libraries/sycl-info/default.nix            | 4 ++--
 pkgs/development/libraries/xeus-zmq/default.nix             | 4 ++--
 pkgs/development/libraries/xeus/default.nix                 | 4 ++--
 pkgs/development/libraries/xtensor/default.nix              | 4 ++--
 pkgs/development/python-modules/ifcopenshell/default.nix    | 6 +++---
 pkgs/development/python-modules/libmambapy/default.nix      | 4 ++--
 pkgs/development/python-modules/metawear/default.nix        | 6 +++---
 pkgs/development/python-modules/mlx/default.nix             | 6 +++---
 pkgs/development/python-modules/nocturne/default.nix        | 4 ++--
 pkgs/development/python-modules/qiskit-aer/default.nix      | 4 ++--
 pkgs/development/python-modules/yaramod/default.nix         | 4 ++--
 pkgs/development/rocm-modules/5/migraphx/default.nix        | 4 ++--
 pkgs/development/rocm-modules/5/miopen/default.nix          | 4 ++--
 pkgs/development/rocm-modules/6/migraphx/default.nix        | 4 ++--
 pkgs/development/rocm-modules/6/miopen/default.nix          | 4 ++--
 pkgs/development/tools/build-managers/bear/default.nix      | 4 ++--
 pkgs/development/tools/language-servers/nixd/default.nix    | 4 ++--
 pkgs/games/openrct2/default.nix                             | 4 ++--
 pkgs/games/openttd/default.nix                              | 4 ++--
 pkgs/games/performous/default.nix                           | 4 ++--
 pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix    | 4 ++--
 pkgs/os-specific/linux/sysdig/default.nix                   | 4 ++--
 pkgs/servers/nominatim/default.nix                          | 4 ++--
 pkgs/servers/sql/proxysql/default.nix                       | 4 ++--
 pkgs/tools/filesystems/irods/common.nix                     | 6 +++---
 pkgs/tools/filesystems/irods/default.nix                    | 4 ++--
 pkgs/tools/graphics/mangohud/default.nix                    | 4 ++--
 pkgs/tools/misc/gummy/default.nix                           | 4 ++--
 pkgs/tools/misc/torrenttools/default.nix                    | 4 ++--
 pkgs/tools/networking/toxvpn/default.nix                    | 4 ++--
 pkgs/tools/package-management/lix/common.nix                | 4 ++--
 pkgs/tools/package-management/micromamba/default.nix        | 4 ++--
 pkgs/tools/package-management/nix-du/default.nix            | 4 ++--
 pkgs/tools/package-management/nix-eval-jobs/default.nix     | 6 +++---
 pkgs/tools/package-management/nix/common.nix                | 4 ++--
 pkgs/tools/text/poedit/default.nix                          | 6 +++---
 89 files changed, 186 insertions(+), 186 deletions(-)

diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
index 2880bce40f8b..bdcdc71b8359 100644
--- a/pkgs/applications/audio/giada/default.nix
+++ b/pkgs/applications/audio/giada/default.nix
@@ -18,7 +18,7 @@
 , libogg
 , libvorbis
 , libopus
-, nlohmann_json
+, nlohmann-json
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libmpg123
     libsndfile
     libsamplerate
-    nlohmann_json
+    nlohmann-json
     alsa-lib
     libXpm
     libpulseaudio
diff --git a/pkgs/applications/misc/nwg-launchers/default.nix b/pkgs/applications/misc/nwg-launchers/default.nix
index 4e2447379bdd..9a2a881ed641 100644
--- a/pkgs/applications/misc/nwg-launchers/default.nix
+++ b/pkgs/applications/misc/nwg-launchers/default.nix
@@ -4,7 +4,7 @@
 , gtkmm3
 , meson
 , ninja
-, nlohmann_json
+, nlohmann-json
 , pkg-config
 , swaylock
 , makeWrapper
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtkmm3
-    nlohmann_json
+    nlohmann-json
     gtk-layer-shell
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/abaddon/default.nix b/pkgs/applications/networking/instant-messengers/abaddon/default.nix
index a8db4395645f..8a5451bc775b 100644
--- a/pkgs/applications/networking/instant-messengers/abaddon/default.nix
+++ b/pkgs/applications/networking/instant-messengers/abaddon/default.nix
@@ -14,7 +14,7 @@
 , libpulseaudio
 , libsecret
 , libsodium
-, nlohmann_json
+, nlohmann-json
 , pcre2
 , spdlog
 , sqlite
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     libopus
     libsecret
     libsodium
-    nlohmann_json
+    nlohmann-json
     pcre2
     spdlog
     sqlite
diff --git a/pkgs/applications/networking/ktailctl/default.nix b/pkgs/applications/networking/ktailctl/default.nix
index 5c691e239d21..72ab4f6c45c4 100644
--- a/pkgs/applications/networking/ktailctl/default.nix
+++ b/pkgs/applications/networking/ktailctl/default.nix
@@ -18,7 +18,7 @@
 , kirigami
 , kirigami-addons
 , knotifications
-, nlohmann_json
+, nlohmann-json
 , qqc2-desktop-style
 }:
 
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
     kirigami
     kirigami-addons
     knotifications
-    nlohmann_json
+    nlohmann-json
     qqc2-desktop-style
   ];
 
diff --git a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
index 6308235998cf..8beb1eea9baf 100644
--- a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
+++ b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
@@ -6,7 +6,7 @@
 , gtest
 , libtorrent
 , ncurses
-, jsonRpcSupport ? true, nlohmann_json
+, jsonRpcSupport ? true, nlohmann-json
 , xmlRpcSupport ? true, xmlrpc_c
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     libtorrent
     ncurses
   ]
-  ++ lib.optional jsonRpcSupport nlohmann_json
+  ++ lib.optional jsonRpcSupport nlohmann-json
   ++ lib.optional xmlRpcSupport xmlrpc_c;
 
   cmakeFlags = [
diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
index 00db925c5dac..ce623ffcec29 100644
--- a/pkgs/applications/networking/p2p/lokinet/default.nix
+++ b/pkgs/applications/networking/p2p/lokinet/default.nix
@@ -6,7 +6,7 @@
 , libevent
 , libsodium
 , libuv
-, nlohmann_json
+, nlohmann-json
 , pkg-config
 , spdlog
 , fmt_9
@@ -52,7 +52,7 @@ in stdenv.mkDerivation rec {
     libevent
     libuv
     libsodium
-    nlohmann_json
+    nlohmann-json
     spdlog'
     sqlite
     systemd
diff --git a/pkgs/applications/radio/pothos/default.nix b/pkgs/applications/radio/pothos/default.nix
index ac28698a4609..2125f26a4695 100644
--- a/pkgs/applications/radio/pothos/default.nix
+++ b/pkgs/applications/radio/pothos/default.nix
@@ -11,7 +11,7 @@
 , qtbase
 , qtsvg
 , qwt6_1
-, nlohmann_json
+, nlohmann-json
 , soapysdr-with-plugins
 , portaudio
 , alsa-lib
@@ -45,7 +45,7 @@ mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config doxygen wrapQtAppsHook ];
 
   buildInputs = [
-    pcre poco qtbase qtsvg qwt6_1 nlohmann_json
+    pcre poco qtbase qtsvg qwt6_1 nlohmann-json
     soapysdr-with-plugins portaudio alsa-lib muparserx python3
   ];
 
diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index 0d795611b95a..500c22cf67d6 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -11,7 +11,7 @@
 , uhdm
 , antlr4
 , capnproto
-, nlohmann_json
+, nlohmann-json
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     uhdm
     capnproto
     antlr4.runtime.cpp
-    nlohmann_json
+    nlohmann-json
   ];
 
   cmakeFlags = [
diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 32de529c5544..f03ee141cb5d 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -32,7 +32,7 @@
 , openblas
 , openssl
 , pcre
-, nlohmann_json
+, nlohmann-json
 , pkg-config
 , procps
 , python
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
   propagatedBuildInputs = [
-    nlohmann_json
+    nlohmann-json
   ];
   buildInputs = [
     davix
@@ -146,7 +146,7 @@ stdenv.mkDerivation rec {
 
     # Hardcode path to fix use with cmake
     sed -i cmake/scripts/ROOTConfig.cmake.in \
-      -e '1iset(nlohmann_json_DIR "${nlohmann_json}/lib/cmake/nlohmann_json/")'
+      -e '1iset(nlohmann_json_DIR "${nlohmann-json}/lib/cmake/nlohmann_json/")'
 
     patchShebangs build/unix/
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
index 7d4ced909df6..99e7b0e499dc 100644
--- a/pkgs/applications/video/mkvtoolnix/default.nix
+++ b/pkgs/applications/video/mkvtoolnix/default.nix
@@ -21,7 +21,7 @@
 , libogg
 , libvorbis
 , libxslt
-, nlohmann_json
+, nlohmann-json
 , pugixml
 , qtbase
 , qtmultimedia
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     libmatroska
     libogg
     libvorbis
-    nlohmann_json
+    nlohmann-json
     pugixml
     qtbase
     qtmultimedia
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 520bcb3bb8cc..29a3cf2549a3 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -46,7 +46,7 @@
 , srt
 , qtwayland
 , wrapQtAppsHook
-, nlohmann_json
+, nlohmann-json
 , websocketpp
 , asio
 , decklinkSupport ? false
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     libva
     srt
     qtwayland
-    nlohmann_json
+    nlohmann-json
     websocketpp
     asio
     libdatachannel
diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
index 9037ccd0ac67..9185504a3ec7 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
@@ -9,7 +9,7 @@
   asio,
   curl,
   libremidi,
-  nlohmann_json,
+  nlohmann-json,
   obs-studio,
   opencv,
   procps,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     asio
     curl
     libremidi
-    nlohmann_json
+    nlohmann-json
     obs-studio
     opencv
     procps
diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
index 39dbac8b5289..777bb6efd7b7 100644
--- a/pkgs/applications/window-managers/wayfire/default.nix
+++ b/pkgs/applications/window-managers/wayfire/default.nix
@@ -21,7 +21,7 @@
 , wayland-scanner
 , wlroots
 , pango
-, nlohmann_json
+, nlohmann-json
 , xorg
 }:
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     wayland-protocols
     xorg.xcbutilwm
-    nlohmann_json
+    nlohmann-json
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
index 5b4161cc4543..26b61b072e8d 100644
--- a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
+++ b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
@@ -10,7 +10,7 @@
 , libevdev
 , libinput
 , libxkbcommon
-, nlohmann_json
+, nlohmann-json
 , xcbutilwm
 , gtkmm3
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevdev
     libinput
     libxkbcommon
-    nlohmann_json
+    nlohmann-json
     xcbutilwm
     gtkmm3
   ];
diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index 90899330ea3d..5f3cbd1192bd 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -16,7 +16,7 @@
   makeDesktopItem,
   makeWrapper,
   ninja,
-  nlohmann_json,
+  nlohmann-json,
   pkg-config,
   python3,
   spdlog,
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libpulseaudio
     libzip
-    nlohmann_json
+    nlohmann-json
     spdlog
     stormlib'
     tinyxml-2
diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
index e34bebff8f26..1566e8c36674 100644
--- a/pkgs/by-name/an/ananicy-cpp/package.nix
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -6,7 +6,7 @@
   cmake,
   pkg-config,
   spdlog,
-  nlohmann_json,
+  nlohmann-json,
   systemd,
   libbpf,
   elfutils,
@@ -50,7 +50,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     pcre2
     spdlog
-    nlohmann_json
+    nlohmann-json
     systemd
     zlib
   ] ++ lib.optionals withBpf [
diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
index 104293c9be56..eefdcf7d7b92 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/package.nix
+++ b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
@@ -8,7 +8,7 @@
   fetchFromGitHub,
   fetchurl,
   fmt,
-  nlohmann_json,
+  nlohmann-json,
   qt5,
   spdlog,
   substituteAll,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
       curlpp_src = curlpp.src;
       doctest_src = doctest;
       fmt_src = fmt;
-      nlohmann_json_src = nlohmann_json;
+      nlohmann_json_src = nlohmann-json;
       pugixml_src = fetchFromGitHub {
         owner = "muttleyxd";
         repo = "pugixml";
diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 04a5678f38f1..4dc4893058b1 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -32,7 +32,7 @@
   lz4,
   minio,
   ninja,
-  nlohmann_json,
+  nlohmann-json,
   openssl,
   perl,
   protobuf,
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
       gtest
       libbacktrace
       lz4
-      nlohmann_json # alternative JSON parser to rapidjson
+      nlohmann-json # alternative JSON parser to rapidjson
       protobuf # substrait requires protobuf
       rapidjson
       re2
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
       curl
       google-cloud-cpp
       grpc
-      nlohmann_json
+      nlohmann-json
     ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 5c371efca5d3..9bd8ce5f9c9a 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -28,7 +28,7 @@
   meson,
   ninja,
   nix-update-script,
-  nlohmann_json,
+  nlohmann-json,
   pipewire,
   pkg-config,
   rnnoise,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     libsndfile
     lilv
     lv2
-    nlohmann_json
+    nlohmann-json
     pipewire
     rnnoise
     rubberband
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 1136b959d794..9b4531e81062 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -58,7 +58,7 @@ buildFHSEnv {
         libpulseaudio
         libva
         ninja
-        nlohmann_json
+        nlohmann-json
         openxr-loader
         pipewire
         systemdLibs # udev
diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
index 61cbc8c842c4..e7eb3a07f5a0 100644
--- a/pkgs/by-name/ha/harmonia/package.nix
+++ b/pkgs/by-name/ha/harmonia/package.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , libsodium
 , nixVersions
-, nlohmann_json
+, nlohmann-json
 , openssl
 , pkg-config
 , rustPlatform
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
     boost
     libsodium
     openssl
-    nlohmann_json
+    nlohmann-json
     nixVersions.nix_2_24
   ];
 
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 42ebcc581caf..e9f36a58bf21 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -20,7 +20,7 @@
 , prometheus-cpp
 , nukeReferences
 , git
-, nlohmann_json
+, nlohmann-json
 , docbook_xsl
 , openssh
 , openldap
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     pixz
     boost
     postgresql
-    nlohmann_json
+    nlohmann-json
     prometheus-cpp
   ];
 
diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index 55283031e79d..0f318086446d 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -18,7 +18,7 @@
   jansson,
   curl,
   fmt_8,
-  nlohmann_json,
+  nlohmann-json,
   yara,
   rsync,
   autoPatchelfHook,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     jansson
     libGLU
     mbedtls
-    nlohmann_json
+    nlohmann-json
     yara
   ];
 
diff --git a/pkgs/by-name/in/inja/package.nix b/pkgs/by-name/in/inja/package.nix
index 01310b2aac14..748ff803df31 100644
--- a/pkgs/by-name/in/inja/package.nix
+++ b/pkgs/by-name/in/inja/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  nlohmann_json,
+  nlohmann-json,
   doctest,
   callPackage,
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ nlohmann_json ];
+  propagatedBuildInputs = [ nlohmann-json ];
 
   cmakeFlags = [
     (lib.cmakeBool "INJA_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 188275786501..039a39b40805 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 
   fmt_10,
-  nlohmann_json,
+  nlohmann-json,
   cli11,
   microsoft-gsl,
   libgit2,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     # under the key .repositories.fmt
     fmt_10
     microsoft-gsl
-    nlohmann_json
+    nlohmann-json
 
     # Dependencies of the compiled just-mr
     curl
diff --git a/pkgs/by-name/ka/kazv/package.nix b/pkgs/by-name/ka/kazv/package.nix
index 048bc2c837cd..e32b41fe0863 100644
--- a/pkgs/by-name/ka/kazv/package.nix
+++ b/pkgs/by-name/ka/kazv/package.nix
@@ -11,7 +11,7 @@
   kdePackages,
   lager,
   libkazv,
-  nlohmann_json,
+  nlohmann-json,
   olm,
   pkg-config,
   qt6,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.knotifications
     lager
     libkazv
-    nlohmann_json
+    nlohmann-json
     olm
     qt6.qtbase
     qt6.qtimageformats
diff --git a/pkgs/by-name/li/libkazv/package.nix b/pkgs/by-name/li/libkazv/package.nix
index f4d2afa5a317..6cb4d7b6ecfb 100644
--- a/pkgs/by-name/li/libkazv/package.nix
+++ b/pkgs/by-name/li/libkazv/package.nix
@@ -11,7 +11,7 @@
   libcpr,
   libhttpserver,
   libmicrohttpd,
-  nlohmann_json,
+  nlohmann-json,
   olm,
   pkg-config,
   zug,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libhttpserver
     libmicrohttpd
     olm
-    nlohmann_json
+    nlohmann-json
     zug
   ];
 
diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
index 435d15c34a5d..4205e5bd2fb4 100644
--- a/pkgs/by-name/li/libmamba/package.nix
+++ b/pkgs/by-name/li/libmamba/package.nix
@@ -6,7 +6,7 @@
   fmt,
   spdlog,
   tl-expected,
-  nlohmann_json,
+  nlohmann-json,
   yaml-cpp,
   simdjson,
   reproc,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     fmt
     spdlog
     tl-expected
-    nlohmann_json
+    nlohmann-json
     yaml-cpp
     simdjson
     reproc
diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
index 8dae667a6b54..53b946e2538d 100644
--- a/pkgs/by-name/li/lime3ds/package.nix
+++ b/pkgs/by-name/li/lime3ds/package.nix
@@ -18,7 +18,7 @@
 , libpulseaudio
 , libunwind
 , libusb1
-, nlohmann_json
+, nlohmann-json
 , openal
 , openssl
 , pipewire
@@ -70,7 +70,7 @@ in stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libunwind
     libusb1
-    nlohmann_json
+    nlohmann-json
     openal
     openssl
     pipewire
diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
index b6022a04303d..c872149a68d6 100644
--- a/pkgs/by-name/ma/manticoresearch/package.nix
+++ b/pkgs/by-name/ma/manticoresearch/package.nix
@@ -10,7 +10,7 @@
 , libstemmer
 , mariadb-connector-c
 , re2
-, nlohmann_json
+, nlohmann-json
 , testers
 , manticoresearch
 }:
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     icu.dev
     libstemmer
     mariadb-connector-c
-    nlohmann_json
+    nlohmann-json
     uni-algo
     re2
   ];
diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
index e1e0a3b771c1..58f217ac581e 100644
--- a/pkgs/by-name/me/mesonlsp/package.nix
+++ b/pkgs/by-name/me/mesonlsp/package.nix
@@ -15,7 +15,7 @@
   libossp_uuid,
   libpkgconf,
   libuuid,
-  nlohmann_json,
+  nlohmann-json,
   pkgsStatic,
 
   mesonlsp,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       curl
       libarchive
       libpkgconf
-      nlohmann_json
+      nlohmann-json
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libossp_uuid
diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index 2a6ff5f5c53e..277adf5c73df 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -18,7 +18,7 @@
   libxkbcommon,
   mesa,
   mir,
-  nlohmann_json,
+  nlohmann-json,
   pcre2,
   pkg-config,
   wayland,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     mesa # gbm.h
     mir
-    nlohmann_json
+    nlohmann-json
     pcre2
     wayland
     yaml-cpp
diff --git a/pkgs/by-name/mt/mtxclient/package.nix b/pkgs/by-name/mt/mtxclient/package.nix
index 2d47a07b2645..ad8997a00391 100644
--- a/pkgs/by-name/mt/mtxclient/package.nix
+++ b/pkgs/by-name/mt/mtxclient/package.nix
@@ -7,7 +7,7 @@
   coeurl,
   curl,
   libevent,
-  nlohmann_json,
+  nlohmann-json,
   olm,
   openssl,
   re2,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     coeurl
     curl
     libevent
-    nlohmann_json
+    nlohmann-json
     olm
     openssl
     re2
diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index 2e1bf3126d75..9f0c69b7ec68 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -15,7 +15,7 @@
   lmdb,
   lmdbxx,
   mtxclient,
-  nlohmann_json,
+  nlohmann-json,
   olm,
   re2,
   spdlog,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
       libsecret
       lmdb
       mtxclient
-      nlohmann_json
+      nlohmann-json
       olm
       qt6Packages.qtbase
       qt6Packages.qtimageformats
diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
index ec4a9dee34e2..7d6fd5d0a65a 100644
--- a/pkgs/by-name/ni/nix-inspect/package.nix
+++ b/pkgs/by-name/ni/nix-inspect/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   boost,
-  nlohmann_json,
+  nlohmann-json,
   nixVersions,
   pkg-config,
   meson,
@@ -28,7 +28,7 @@
 
     buildInputs = [
       boost
-      nlohmann_json
+      nlohmann-json
       nixVersions.nix_2_19.dev
     ];
 
diff --git a/pkgs/by-name/ni/nix-unit/package.nix b/pkgs/by-name/ni/nix-unit/package.nix
index ddcf0c2a43a9..1ac78dacd98f 100644
--- a/pkgs/by-name/ni/nix-unit/package.nix
+++ b/pkgs/by-name/ni/nix-unit/package.nix
@@ -8,7 +8,7 @@
 , meson
 , ninja
 , nixVersions
-, nlohmann_json
+, nlohmann-json
 , pkg-config
 , fetchFromGitHub
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    nlohmann_json
+    nlohmann-json
     # We pin the nix version to a known working one here as upgrades can likely break the build.
     # Since the nix language is rather stable we don't always need to have the latest and greatest for unit tests
     # On each update of nix unit we should re-evaluate what version we need.
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     pkg-config
     ninja
-    # nlohmann_json can be only discovered via cmake files
+    # nlohmann-json can be only discovered via cmake files
     cmake
   ] ++ lib.optional stdenv.cc.isClang [ clang-tools ];
 
diff --git a/pkgs/by-name/nl/nlohmann-json/package.nix b/pkgs/by-name/nl/nlohmann-json/package.nix
index 339db2bb0879..df78d37d0bd2 100644
--- a/pkgs/by-name/nl/nlohmann-json/package.nix
+++ b/pkgs/by-name/nl/nlohmann-json/package.nix
@@ -11,7 +11,7 @@ let
     hash = "sha256-bG34W63ew7haLnC82A3lS7bviPDnApLipaBjJAjLcVk=";
   };
 in stdenv.mkDerivation (finalAttrs: {
-  pname = "nlohmann_json";
+  pname = "nlohmann-json";
   version = "3.11.3";
 
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
index a6317b1f7b28..00d9ccb5f044 100644
--- a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, nlohmann_json
+, nlohmann-json
 , cmake
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Ybr5dNmjBBPTYPvgorJ6t2+zvAjxYQISWXJmgUVHBVE=";
   };
 
-  buildInputs = [ nlohmann_json ];
+  buildInputs = [ nlohmann-json ];
   nativeBuildInputs = [ cmake ];
 
   meta = {
diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index 71e66a0dc69e..ec97c7e26b26 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   python3,
   opencv,
-  nlohmann_json,
+  nlohmann-json,
   nanoflann,
   glm,
   cxxopts,
@@ -44,7 +44,7 @@ stdenv'.mkDerivation {
   ];
 
   buildInputs = [
-    nlohmann_json
+    nlohmann-json
     nanoflann
     glm
     cxxopts
diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 47f4d7b73155..0b322d2cf9f1 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -7,7 +7,7 @@
 , curl
 , grpc
 , prometheus-cpp
-, nlohmann_json
+, nlohmann-json
 , nix-update-script
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     grpc
-    nlohmann_json
+    nlohmann-json
     prometheus-cpp
     protobuf
   ];
diff --git a/pkgs/by-name/os/osm2pgsql/package.nix b/pkgs/by-name/os/osm2pgsql/package.nix
index 85bd3dcac2e7..93f625bdce2a 100644
--- a/pkgs/by-name/os/osm2pgsql/package.nix
+++ b/pkgs/by-name/os/osm2pgsql/package.nix
@@ -14,7 +14,7 @@
 , lua
 , luajit
 , libosmium
-, nlohmann_json
+, nlohmann-json
 , opencv
 , potrace
 , protozero
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     fmt_11
     libosmium
-    nlohmann_json
+    nlohmann-json
     opencv
     postgresql
     potrace
diff --git a/pkgs/by-name/sh/shaka-packager/package.nix b/pkgs/by-name/sh/shaka-packager/package.nix
index 6c1cd25bd2e1..a8576d5edb4f 100644
--- a/pkgs/by-name/sh/shaka-packager/package.nix
+++ b/pkgs/by-name/sh/shaka-packager/package.nix
@@ -10,7 +10,7 @@
   abseil-cpp,
   curl,
   gtest,
-  nlohmann_json,
+  nlohmann-json,
   libpng,
   libxml2,
   libwebm,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     abseil-cpp
     curl
     gtest
-    nlohmann_json
+    nlohmann-json
     libpng
     libxml2
     libwebm
diff --git a/pkgs/by-name/sq/sqlite-vss/package.nix b/pkgs/by-name/sq/sqlite-vss/package.nix
index bc3612ceebe0..cf964460afad 100644
--- a/pkgs/by-name/sq/sqlite-vss/package.nix
+++ b/pkgs/by-name/sq/sqlite-vss/package.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , gomp
 , llvmPackages
-, nlohmann_json
+, nlohmann-json
 , sqlite
 , stdenv
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ nlohmann_json faiss sqlite ]
+  buildInputs = [ nlohmann-json faiss sqlite ]
     ++ lib.optional stdenv.hostPlatform.isLinux gomp
     ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
index 7d9fee386651..2c451ca29a40 100644
--- a/pkgs/by-name/sw/swaymux/package.nix
+++ b/pkgs/by-name/sw/swaymux/package.nix
@@ -1,7 +1,7 @@
 { cmake
 , fetchFromGitea
 , lib
-, nlohmann_json
+, nlohmann-json
 , qt6
 , stdenv
 }:
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OMJ9wKNuvD1Z9KV7Bp7aIA5gWbBl9PmTdGcGegE0vqM=";
   };
 
-  buildInputs = [ qt6.qtwayland nlohmann_json qt6.qtbase];
+  buildInputs = [ qt6.qtwayland nlohmann-json qt6.qtbase];
   nativeBuildInputs = [ cmake qt6.wrapQtAppsHook ];
 
   doCheck = true;
diff --git a/pkgs/by-name/ue/ueberzugpp/package.nix b/pkgs/by-name/ue/ueberzugpp/package.nix
index 0422c54a9d16..80fd1f0f9a12 100644
--- a/pkgs/by-name/ue/ueberzugpp/package.nix
+++ b/pkgs/by-name/ue/ueberzugpp/package.nix
@@ -11,7 +11,7 @@
 , libsodium
 , fmt
 , vips
-, nlohmann_json
+, nlohmann-json
 , libsixel
 , microsoft-gsl
 , chafa
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libsodium
     fmt
     vips
-    nlohmann_json
+    nlohmann-json
     libsixel
     microsoft-gsl
     chafa
diff --git a/pkgs/development/libraries/cpp-ipfs-http-client/default.nix b/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
index d44eed5e76f0..9dc0b8db5c35 100644
--- a/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
+++ b/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, curl, cmake, nlohmann_json }:
+{ lib, stdenv, fetchFromGitHub, curl, cmake, nlohmann-json }:
 
 stdenv.mkDerivation {
   pname = "cpp-ipfs-http-client";
@@ -15,12 +15,12 @@ stdenv.mkDerivation {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace '# Fetch "JSON for Modern C++"' "include_directories(${nlohmann_json}/include)"
+      --replace '# Fetch "JSON for Modern C++"' "include_directories(${nlohmann-json}/include)"
   '';
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ curl ];
-  propagatedBuildInputs = [ nlohmann_json ];
+  propagatedBuildInputs = [ nlohmann-json ];
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=range-loop-construct"
diff --git a/pkgs/development/libraries/cpp-jwt/default.nix b/pkgs/development/libraries/cpp-jwt/default.nix
index a9295629bf20..0ad953033568 100644
--- a/pkgs/development/libraries/cpp-jwt/default.nix
+++ b/pkgs/development/libraries/cpp-jwt/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, openssl, gtest, nlohmann_json }:
+{ lib, stdenv, fetchFromGitHub, cmake, openssl, gtest, nlohmann-json }:
 
 stdenv.mkDerivation rec {
   pname = "cpp-jwt";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ gtest openssl nlohmann_json ];
+  buildInputs = [ gtest openssl nlohmann-json ];
 
   doCheck = true;
 
diff --git a/pkgs/development/libraries/frugally-deep/default.nix b/pkgs/development/libraries/frugally-deep/default.nix
index f275ec5f02ba..f2c321be7c9f 100644
--- a/pkgs/development/libraries/frugally-deep/default.nix
+++ b/pkgs/development/libraries/frugally-deep/default.nix
@@ -5,7 +5,7 @@
 , cmake
 , functionalplus
 , eigen
-, nlohmann_json
+, nlohmann-json
 , doctest
 , python3Packages
 , buildTests ? false # Needs tensorflow
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     functionalplus
     eigen
-    nlohmann_json
+    nlohmann-json
   ];
 
   cmakeFlags = lib.optionals buildTests [ "-DFDEEP_BUILD_UNITTEST=ON" ];
diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
index 1822ef939e54..425b3b3130b1 100644
--- a/pkgs/development/libraries/google-cloud-cpp/default.nix
+++ b/pkgs/development/libraries/google-cloud-cpp/default.nix
@@ -10,7 +10,7 @@
 , grpc
 , gtest
 , ninja
-, nlohmann_json
+, nlohmann-json
 , openssl
 , pkg-config
 , protobuf
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     crc32c
     (curl.override { inherit openssl; })
     grpc
-    nlohmann_json
+    nlohmann-json
     openssl
     protobuf
   ];
diff --git a/pkgs/development/libraries/kddockwidgets/default.nix b/pkgs/development/libraries/kddockwidgets/default.nix
index a5cf5cb6fef2..47f8a5c4b610 100644
--- a/pkgs/development/libraries/kddockwidgets/default.nix
+++ b/pkgs/development/libraries/kddockwidgets/default.nix
@@ -8,7 +8,7 @@
 , qtx11extras
 , spdlog
 , fmt
-, nlohmann_json
+, nlohmann-json
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ spdlog fmt nlohmann_json ];
+  buildInputs = [ spdlog fmt nlohmann-json ];
   propagatedBuildInputs = [ qtbase qtdeclarative qtquickcontrols2 qtx11extras ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
index 5dc620fd5c01..14e1e1c377b9 100644
--- a/pkgs/development/libraries/librealsense/default.nix
+++ b/pkgs/development/libraries/librealsense/default.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , cmake
 , libusb1
-, nlohmann_json
+, nlohmann-json
 , ninja
 , pkg-config
 , gcc
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libusb1
     gcc.cc.lib
-    nlohmann_json
+    nlohmann-json
   ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
     ++ lib.optionals enablePython (with pythonPackages; [ python pybind11 ])
     ++ lib.optionals enableGUI [ mesa gtk3 glfw libGLU curl ];
diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 9ac43cc4b1d3..f8234d3d176f 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -12,7 +12,7 @@
 , glibcLocales
 , gtest
 , libpng
-, nlohmann_json
+, nlohmann-json
 , nsync
 , pkg-config
 , python3Packages
@@ -141,7 +141,7 @@ effectiveStdenv.mkDerivation rec {
     eigen
     glibcLocales
     libpng
-    nlohmann_json
+    nlohmann-json
     microsoft-gsl
     pytorch_clog
     zlib
diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index 615d2590c023..6ef54c9d4407 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -9,7 +9,7 @@
 , libtiff
 , curl
 , gtest
-, nlohmann_json
+, nlohmann-json
 , python3
 , cacert
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake pkg-config ];
 
-  buildInputs = [ sqlite libtiff curl nlohmann_json ];
+  buildInputs = [ sqlite libtiff curl nlohmann-json ];
 
   nativeCheckInputs = [ cacert gtest ];
 
diff --git a/pkgs/development/libraries/sycl-info/default.nix b/pkgs/development/libraries/sycl-info/default.nix
index e0c4296cb277..29d436ac143c 100644
--- a/pkgs/development/libraries/sycl-info/default.nix
+++ b/pkgs/development/libraries/sycl-info/default.nix
@@ -5,7 +5,7 @@
 , ocl-icd
 , opencl-headers
 , lyra
-, nlohmann_json
+, nlohmann-json
 , ronn
 , doctest
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    nlohmann_json
+    nlohmann-json
     ronn
     opencl-headers
     ocl-icd
diff --git a/pkgs/development/libraries/xeus-zmq/default.nix b/pkgs/development/libraries/xeus-zmq/default.nix
index 0e27aa511de2..a4a67ab7e8cb 100644
--- a/pkgs/development/libraries/xeus-zmq/default.nix
+++ b/pkgs/development/libraries/xeus-zmq/default.nix
@@ -4,7 +4,7 @@
 , cmake
 , cppzmq
 , libuuid
-, nlohmann_json
+, nlohmann-json
 , openssl
 , xeus
 , xtl
@@ -33,7 +33,7 @@ clangStdenv.mkDerivation rec {
     zeromq
   ];
 
-  propagatedBuildInputs = [ nlohmann_json ];
+  propagatedBuildInputs = [ nlohmann-json ];
 
   meta = {
     description = "ZeroMQ-based middleware for xeus";
diff --git a/pkgs/development/libraries/xeus/default.nix b/pkgs/development/libraries/xeus/default.nix
index 9283f20c335f..a1a4b1493162 100644
--- a/pkgs/development/libraries/xeus/default.nix
+++ b/pkgs/development/libraries/xeus/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , cmake
 , doctest
-, nlohmann_json
+, nlohmann-json
 , libuuid
 , xtl
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    nlohmann_json
+    nlohmann-json
     libuuid
     xtl
   ];
diff --git a/pkgs/development/libraries/xtensor/default.nix b/pkgs/development/libraries/xtensor/default.nix
index 03ac85418710..191dd02d4def 100644
--- a/pkgs/development/libraries/xtensor/default.nix
+++ b/pkgs/development/libraries/xtensor/default.nix
@@ -5,7 +5,7 @@
 , doctest
 , enableAssertions ? false
 , enableBoundChecks ? false # Broadcasts don't pass bound checks
-, nlohmann_json
+, nlohmann-json
 , xtl
 , xsimd
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
   propagatedBuildInputs = [
-    nlohmann_json
+    nlohmann-json
     xtl
     xsimd
   ];
diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index 9feccf84613e..c25e2e098bdc 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -22,7 +22,7 @@
   libaec,
   libxml2,
   mpfr,
-  nlohmann_json,
+  nlohmann-json,
   opencascade-occt_7_6,
   opencollada,
   pcre,
@@ -86,7 +86,7 @@ buildPythonPackage rec {
     libaec
     libxml2
     mpfr
-    nlohmann_json
+    nlohmann-json
     opencascade-occt
     opencollada
     pcre
@@ -125,7 +125,7 @@ buildPythonPackage rec {
     "-DBUILD_IFCPYTHON=ON"
     "-DCITYJSON_SUPPORT=OFF"
     "-DEIGEN_DIR=${eigen}/include/eigen3"
-    "-DJSON_INCLUDE_DIR=${nlohmann_json}/include/"
+    "-DJSON_INCLUDE_DIR=${nlohmann-json}/include/"
     "-DOCC_INCLUDE_DIR=${opencascade-occt}/include/opencascade"
     "-DOCC_LIBRARY_DIR=${lib.getLib opencascade-occt}/lib"
     "-DOPENCOLLADA_INCLUDE_DIR=${opencollada}/include/opencollada"
diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
index 40133e8d7079..f9a63ce84e8f 100644
--- a/pkgs/development/python-modules/libmambapy/default.nix
+++ b/pkgs/development/python-modules/libmambapy/default.nix
@@ -11,7 +11,7 @@
   fmt,
   spdlog,
   tl-expected,
-  nlohmann_json,
+  nlohmann-json,
   yaml-cpp,
   reproc,
   libsolv,
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     fmt
     spdlog
     tl-expected
-    nlohmann_json
+    nlohmann-json
     yaml-cpp
     reproc
     libsolv
diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
index 526e216a2309..bc4534a0b825 100644
--- a/pkgs/development/python-modules/metawear/default.nix
+++ b/pkgs/development/python-modules/metawear/default.nix
@@ -5,7 +5,7 @@
   cython,
   boost,
   bluez,
-  nlohmann_json,
+  nlohmann-json,
   pyserial,
   requests,
   warble,
@@ -26,11 +26,11 @@ buildPythonPackage rec {
   buildInputs = [
     boost
     bluez
-    nlohmann_json
+    nlohmann-json
   ];
 
   postPatch = ''
-    # remove vendored nlohmann_json
+    # remove vendored nlohmann-json
     rm MetaWear-SDK-Cpp/src/metawear/dfu/cpp/json.hpp
     substituteInPlace MetaWear-SDK-Cpp/src/metawear/dfu/cpp/file_operations.cpp \
         --replace '#include "json.hpp"' '#include <nlohmann/json.hpp>'
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index ac90ebb89808..aa560eb6eceb 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -19,7 +19,7 @@ let
     rev = "af7d88d808a7608a33723fba067036202910acb3";
     hash = "sha256-LqNvnUbmq0iziD9VP5OTJCSIy+y/hp5lKCUV7RtKTvM=";
   };
-  nlohmann_json = fetchFromGitHub {
+  nlohmann-json' = fetchFromGitHub {
     owner = "nlohmann";
     repo = "json";
     rev = "v3.11.3";
@@ -58,7 +58,7 @@ buildPythonPackage rec {
     CMAKE_ARGS = toString [
       (lib.cmakeBool "MLX_BUILD_METAL" false)
       (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
-      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json}")
+      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann-json'}")
     ];
   };
 
@@ -68,7 +68,7 @@ buildPythonPackage rec {
     xcbuild
     zsh
     gguf-tools
-    nlohmann_json
+    nlohmann-json'
     setuptools
   ];
 
diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
index 0934e6fd2535..3301bf603c85 100644
--- a/pkgs/development/python-modules/nocturne/default.nix
+++ b/pkgs/development/python-modules/nocturne/default.nix
@@ -5,7 +5,7 @@
   gtest,
   hydra-core,
   lib,
-  nlohmann_json,
+  nlohmann-json,
   pybind11,
   pyvirtualdisplay,
   sfml,
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   # Simulate the git submodules but with nixpkgs dependencies
   postUnpack = ''
     rm -rf $sourceRoot/third_party/*
-    ln -s ${nlohmann_json.src} $sourceRoot/third_party/json
+    ln -s ${nlohmann-json.src} $sourceRoot/third_party/json
     ln -s ${pybind11.src} $sourceRoot/third_party/pybind11
   '';
 
diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index 62c404ff9720..f1f10e7bbe9d 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -11,7 +11,7 @@
   fmt,
   muparserx,
   ninja,
-  nlohmann_json,
+  nlohmann-json,
   spdlog,
   # Python Inputs
   cvxpy,
@@ -59,7 +59,7 @@ buildPythonPackage rec {
   buildInputs = [
     blas
     catch2
-    nlohmann_json
+    nlohmann-json
     fmt
     muparserx
     spdlog
diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
index 78589108f7e0..cbc14f878ffe 100644
--- a/pkgs/development/python-modules/yaramod/default.nix
+++ b/pkgs/development/python-modules/yaramod/default.nix
@@ -8,7 +8,7 @@
   pythonOlder,
   gtest,
   pybind11,
-  nlohmann_json,
+  nlohmann-json,
 }:
 
 let
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   postPatch = ''
     rm -r deps/googletest deps/pog/ deps/pybind11/ deps/json/json.hpp
     cp -r --no-preserve=all ${pog} deps/pog/
-    cp -r --no-preserve=all ${nlohmann_json.src}/single_include/nlohmann/json.hpp deps/json/
+    cp -r --no-preserve=all ${nlohmann-json.src}/single_include/nlohmann/json.hpp deps/json/
     cp -r --no-preserve=all ${pybind11.src} deps/pybind11/
     cp -r --no-preserve=all ${gtest.src} deps/googletest/
   '';
diff --git a/pkgs/development/rocm-modules/5/migraphx/default.nix b/pkgs/development/rocm-modules/5/migraphx/default.nix
index 006a5ca9990b..15f5872d358b 100644
--- a/pkgs/development/rocm-modules/5/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/5/migraphx/default.nix
@@ -15,7 +15,7 @@
 , miopen
 , protobuf
 , half
-, nlohmann_json
+, nlohmann-json
 , msgpack
 , sqlite
 , oneDNN_2
@@ -91,7 +91,7 @@ in stdenv.mkDerivation (finalAttrs: {
     miopen
     protobuf
     half
-    nlohmann_json
+    nlohmann-json
     msgpack
     sqlite
     oneDNN_2
diff --git a/pkgs/development/rocm-modules/5/miopen/default.nix b/pkgs/development/rocm-modules/5/miopen/default.nix
index 1c072ef1a304..053661e1f43e 100644
--- a/pkgs/development/rocm-modules/5/miopen/default.nix
+++ b/pkgs/development/rocm-modules/5/miopen/default.nix
@@ -21,7 +21,7 @@
 , sqlite
 , bzip2
 , lbzip2
-, nlohmann_json
+, nlohmann-json
 , texliveSmall
 , doxygen
 , sphinx
@@ -145,7 +145,7 @@ in stdenv.mkDerivation (finalAttrs: {
     boost
     sqlite
     bzip2
-    nlohmann_json
+    nlohmann-json
     frugally-deep
   ] ++ lib.optionals buildDocs [
     latex
diff --git a/pkgs/development/rocm-modules/6/migraphx/default.nix b/pkgs/development/rocm-modules/6/migraphx/default.nix
index 4cc2e4bd24b3..24a78b620481 100644
--- a/pkgs/development/rocm-modules/6/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/6/migraphx/default.nix
@@ -14,7 +14,7 @@
 , miopen
 , protobuf
 , half
-, nlohmann_json
+, nlohmann-json
 , msgpack
 , sqlite
 , oneDNN_2
@@ -90,7 +90,7 @@ in stdenv.mkDerivation (finalAttrs: {
     miopen
     protobuf
     half
-    nlohmann_json
+    nlohmann-json
     msgpack
     sqlite
     oneDNN_2
diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index 0b57cf6592cb..5256c6b34c28 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -20,7 +20,7 @@
 , sqlite
 , bzip2
 , lbzip2
-, nlohmann_json
+, nlohmann-json
 , texliveSmall
 , doxygen
 , sphinx
@@ -148,7 +148,7 @@ in stdenv.mkDerivation (finalAttrs: {
     boost
     sqlite
     bzip2
-    nlohmann_json
+    nlohmann-json
     frugally-deep
     roctracer
   ] ++ lib.optionals buildDocs [
diff --git a/pkgs/development/tools/build-managers/bear/default.nix b/pkgs/development/tools/build-managers/bear/default.nix
index 489181187c4e..65f8de1479d3 100644
--- a/pkgs/development/tools/build-managers/bear/default.nix
+++ b/pkgs/development/tools/build-managers/bear/default.nix
@@ -8,7 +8,7 @@
   grpc,
   protobuf_25,
   openssl,
-  nlohmann_json,
+  nlohmann-json,
   gtest,
   spdlog,
   c-ares,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     grpc
     protobuf_25
     openssl
-    nlohmann_json
+    nlohmann-json
     gtest
     spdlog
     c-ares
diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index ffa06bb33933..09f24b64f78b 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -13,7 +13,7 @@
   nixd,
   nixf,
   nixt,
-  nlohmann_json,
+  nlohmann-json,
   pkg-config,
   testers,
   python3,
@@ -73,7 +73,7 @@ in
       buildInputs = [
         gtest
         boost182
-        nlohmann_json
+        nlohmann-json
       ];
 
       passthru.tests.pkg-config = testers.hasPkgConfigModules {
diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
index 35699d492777..f4005ef240c5 100644
--- a/pkgs/games/openrct2/default.nix
+++ b/pkgs/games/openrct2/default.nix
@@ -21,7 +21,7 @@
 , libpthreadstubs
 , libvorbis
 , libzip
-, nlohmann_json
+, nlohmann-json
 , openssl
 , pkg-config
 , speexdsp
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
     libpthreadstubs
     libvorbis
     libzip
-    nlohmann_json
+    nlohmann-json
     openssl
     speexdsp
     zlib
diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
index 9276e094853d..b920695cf65d 100644
--- a/pkgs/games/openttd/default.nix
+++ b/pkgs/games/openttd/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchzip, cmake, pkg-config
 , SDL2, libpng, zlib, xz, freetype, fontconfig
-, nlohmann_json, curl, icu, harfbuzz, expat, glib, pcre2
+, nlohmann-json, curl, icu, harfbuzz, expat, glib, pcre2
 , withOpenGFX ? true, withOpenSFX ? true, withOpenMSX ? true
 , withFluidSynth ? true, audioDriver ? "alsa"
 , fluidsynth, soundfont-fluid, libsndfile
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkg-config makeWrapper ];
   buildInputs = [
     SDL2 libpng xz zlib freetype fontconfig
-    nlohmann_json curl icu harfbuzz expat glib pcre2
+    nlohmann-json curl icu harfbuzz expat glib pcre2
   ] ++ lib.optionals withFluidSynth [
     fluidsynth soundfont-fluid libsndfile
     flac libogg libvorbis libopus libmpg123 pulseaudio alsa-lib libjack2
diff --git a/pkgs/games/performous/default.nix b/pkgs/games/performous/default.nix
index 20a40922544e..4128b1b93002 100644
--- a/pkgs/games/performous/default.nix
+++ b/pkgs/games/performous/default.nix
@@ -15,7 +15,7 @@
 , libepoxy
 , librsvg
 , libxmlxx
-, nlohmann_json
+, nlohmann-json
 , pango
 , pkg-config
 , portaudio
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     libepoxy
     librsvg
     libxmlxx
-    nlohmann_json
+    nlohmann-json
     pango
     portaudio
   ];
diff --git a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
index 99e5c4b1a09c..7e7738985cab 100644
--- a/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
+++ b/pkgs/os-specific/linux/sgx/azure-dcap-client/default.nix
@@ -3,7 +3,7 @@
 , fetchpatch
 , lib
 , curl
-, nlohmann_json
+, nlohmann-json
 , openssl
 , pkg-config
 , linkFarmFromDrvs
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     curl
-    nlohmann_json
+    nlohmann-json
     openssl
   ];
 
diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index 38779e28ceb1..e1662122b7d1 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -19,7 +19,7 @@
   protobuf,
   grpc,
   yaml-cpp,
-  nlohmann_json,
+  nlohmann-json,
   re2,
   zstd,
   uthash,
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
     grpc
     yaml-cpp
     jsoncpp
-    nlohmann_json
+    nlohmann-json
     zstd
     uthash
     clang
diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
index 529849625d93..45135b9e71fe 100644
--- a/pkgs/servers/nominatim/default.nix
+++ b/pkgs/servers/nominatim/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, fetchurl
-, clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc, nlohmann_json
+, clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc, nlohmann-json
 # Nominatim needs to be built with the same postgres version it will target
 , postgresql
 , python3, php, lua
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     zlib
     expat
     boost
-    nlohmann_json
+    nlohmann-json
     (python3.withPackages (ps: with ps; [
       pyyaml
       python-dotenv
diff --git a/pkgs/servers/sql/proxysql/default.nix b/pkgs/servers/sql/proxysql/default.nix
index ed04908180ee..f12c5530bafd 100644
--- a/pkgs/servers/sql/proxysql/default.nix
+++ b/pkgs/servers/sql/proxysql/default.nix
@@ -20,7 +20,7 @@
 , libmicrohttpd
 , libuuid
 , lz4
-, nlohmann_json
+, nlohmann-json
 , openssl
 , pcre
 , perl
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     pushd json
     rm json.hpp
-    ln -s ${nlohmann_json.src}/single_include/nlohmann/json.hpp .
+    ln -s ${nlohmann-json.src}/single_include/nlohmann/json.hpp .
     popd
 
     pushd prometheus-cpp/prometheus-cpp/3rdparty
diff --git a/pkgs/tools/filesystems/irods/common.nix b/pkgs/tools/filesystems/irods/common.nix
index c2e09220a957..e2c619b8d4a9 100644
--- a/pkgs/tools/filesystems/irods/common.nix
+++ b/pkgs/tools/filesystems/irods/common.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, bzip2, zlib, autoconf, automake, cmake, help2man, texinfo, libtool, cppzmq, libarchive
 , avro-cpp, boost, zeromq, openssl, pam, libiodbc, libkrb5, gcc, libcxx, which, catch2, nanodbc, fmt
-, nlohmann_json, spdlog, curl }:
+, nlohmann-json, spdlog, curl }:
 
 # Common attributes of irods packages
 
 {
   nativeBuildInputs = [ autoconf automake cmake help2man texinfo which gcc ];
   buildInputs = [ bzip2 zlib libtool cppzmq libarchive avro-cpp zeromq openssl pam libiodbc libkrb5 boost
-                  libcxx catch2 nanodbc fmt nlohmann_json spdlog curl ];
+                  libcxx catch2 nanodbc fmt nlohmann-json spdlog curl ];
 
   cmakeFlags = [
     "-DIRODS_EXTERNALS_FULLPATH_CLANG=${stdenv.cc}"
@@ -20,7 +20,7 @@
     "-DIRODS_EXTERNALS_FULLPATH_CATCH2=${catch2}"
     "-DIRODS_EXTERNALS_FULLPATH_NANODBC=${nanodbc}"
     "-DIRODS_EXTERNALS_FULLPATH_FMT=${fmt}"
-    "-DIRODS_EXTERNALS_FULLPATH_JSON=${nlohmann_json}"
+    "-DIRODS_EXTERNALS_FULLPATH_JSON=${nlohmann-json}"
     "-DIRODS_EXTERNALS_FULLPATH_SPDLOG=${spdlog}"
     "-DIRODS_LINUX_DISTRIBUTION_NAME=nix"
     "-DIRODS_LINUX_DISTRIBUTION_VERSION_MAJOR=1.0"
diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
index beddb6959ba4..b3bb42552bef 100644
--- a/pkgs/tools/filesystems/irods/default.nix
+++ b/pkgs/tools/filesystems/irods/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, bzip2, zlib, autoconf, automake, cmake, help2man, texinfo, libtool, cppzmq
 , libarchive, avro-cpp_llvm, boost, zeromq, openssl, pam, libiodbc, libkrb5, gcc, libcxx, which, catch2
-, nanodbc_llvm, fmt, nlohmann_json, spdlog, curl }:
+, nanodbc_llvm, fmt, nlohmann-json, spdlog, curl }:
 
 let
   avro-cpp = avro-cpp_llvm;
@@ -10,7 +10,7 @@ let
     inherit lib stdenv bzip2 zlib autoconf automake cmake
       help2man texinfo libtool cppzmq libarchive
       zeromq openssl pam libiodbc libkrb5 gcc libcxx
-      boost avro-cpp which catch2 nanodbc fmt nlohmann_json
+      boost avro-cpp which catch2 nanodbc fmt nlohmann-json
       spdlog curl;
   };
 in
diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 483be779202c..dfa54bf835c5 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -25,7 +25,7 @@
 , libXNVCtrl
 , wayland
 , libX11
-, nlohmann_json
+, nlohmann-json
 , spdlog
 , glew
 , glfw
@@ -189,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus
-    nlohmann_json
+    nlohmann-json
     spdlog
   ] ++ lib.optionals gamescopeSupport [
     glew
diff --git a/pkgs/tools/misc/gummy/default.nix b/pkgs/tools/misc/gummy/default.nix
index 628d5e9e7d16..e43d41812166 100644
--- a/pkgs/tools/misc/gummy/default.nix
+++ b/pkgs/tools/misc/gummy/default.nix
@@ -12,7 +12,7 @@
 , cli11
 , ddcutil
 , fmt
-, nlohmann_json
+, nlohmann-json
 , spdlog
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     libX11
     libXext
-    nlohmann_json
+    nlohmann-json
     sdbus-cpp
     spdlog
     udev
diff --git a/pkgs/tools/misc/torrenttools/default.nix b/pkgs/tools/misc/torrenttools/default.nix
index 6daa39dd7e73..054b242019b6 100644
--- a/pkgs/tools/misc/torrenttools/default.nix
+++ b/pkgs/tools/misc/torrenttools/default.nix
@@ -12,7 +12,7 @@
 , howard-hinnant-date
 , yaml-cpp
 , ninja
-, nlohmann_json
+, nlohmann-json
 , openssl
 , re2
 , sigslot
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     gsl-lite
     howard-hinnant-date
     yaml-cpp
-    nlohmann_json
+    nlohmann-json
     openssl
     re2
     sigslot
diff --git a/pkgs/tools/networking/toxvpn/default.nix b/pkgs/tools/networking/toxvpn/default.nix
index 1053dd0154a6..449c07bbd0a7 100644
--- a/pkgs/tools/networking/toxvpn/default.nix
+++ b/pkgs/tools/networking/toxvpn/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , cmake
-, nlohmann_json
+, nlohmann-json
 , libtoxcore
 , libsodium
 , libcap
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     sha256 = "sha256-UncU0cpoyy9Z0TCChGmaHpyhW9ctz32gU7n3hgpOEwU=";
   };
 
-  buildInputs = [ libtoxcore nlohmann_json libsodium zeromq ]
+  buildInputs = [ libtoxcore nlohmann-json libsodium zeromq ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap systemd ];
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
index 521c27b7e7bc..bddf2034c086 100644
--- a/pkgs/tools/package-management/lix/common.nix
+++ b/pkgs/tools/package-management/lix/common.nix
@@ -44,7 +44,7 @@ assert (hash == null) -> (src != null);
   mercurial,
   mdbook,
   mdbook-linkcheck,
-  nlohmann_json,
+  nlohmann-json,
   ninja,
   openssl,
   toml11,
@@ -153,7 +153,7 @@ stdenv.mkDerivation {
 
   propagatedBuildInputs = [
     boehmgc
-    nlohmann_json
+    nlohmann-json
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
index 8707d4099f95..46b8ce6868a3 100644
--- a/pkgs/tools/package-management/micromamba/default.nix
+++ b/pkgs/tools/package-management/micromamba/default.nix
@@ -10,7 +10,7 @@
 , libarchive
 , libsolv
 , yaml-cpp
-, nlohmann_json
+, nlohmann-json
 , python3
 , reproc
 , spdlog
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     bzip2
     cli11
-    nlohmann_json
+    nlohmann-json
     curl
     libarchive
     yaml-cpp
diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
index 69289b8955b7..dc74eca6b803 100644
--- a/pkgs/tools/package-management/nix-du/default.nix
+++ b/pkgs/tools/package-management/nix-du/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , rustPlatform
 , nix
-, nlohmann_json
+, nlohmann-json
 , boost
 , graphviz
 , Security
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     boost
     nix
-    nlohmann_json
+    nlohmann-json
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
   nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index 77d3d20624fb..cbbd95f3de2c 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -6,7 +6,7 @@
 , ninja
 , curl
 , nix
-, nlohmann_json
+, nlohmann-json
 , pkg-config
 , stdenv
 }:
@@ -23,13 +23,13 @@ stdenv.mkDerivation rec {
     boost
     nix
     curl
-    nlohmann_json
+    nlohmann-json
   ];
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    # nlohmann_json can be only discovered via cmake files
+    # nlohmann-json can be only discovered via cmake files
     cmake
   ];
 
diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 4d04cbb6274d..999afe5632a7 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -64,7 +64,7 @@ in
 , man
 , mdbook
 , mdbook-linkcheck
-, nlohmann_json
+, nlohmann-json
 , nixosTests
 , nixVersions
 , openssl
@@ -164,7 +164,7 @@ self = stdenv.mkDerivation {
   propagatedBuildInputs = [
     boehmgc
   ] ++ lib.optionals (atLeast27) [
-    nlohmann_json
+    nlohmann-json
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/text/poedit/default.nix b/pkgs/tools/text/poedit/default.nix
index 101a08422c18..4642af7f9edd 100644
--- a/pkgs/tools/text/poedit/default.nix
+++ b/pkgs/tools/text/poedit/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, autoconf, automake, libtool, gettext, pkg-config, wxGTK32,
   boost, icu, lucenepp, asciidoc, libxslt, xmlto, gtk3, gtkspell3, pugixml,
-  nlohmann_json, hicolor-icon-theme, wrapGAppsHook3 }:
+  nlohmann-json, hicolor-icon-theme, wrapGAppsHook3 }:
 
 stdenv.mkDerivation rec {
   pname = "poedit";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf automake asciidoc wrapGAppsHook3
     libxslt xmlto boost libtool pkg-config ];
 
-  buildInputs = [ lucenepp nlohmann_json wxGTK32 icu pugixml gtk3 gtkspell3 hicolor-icon-theme ];
+  buildInputs = [ lucenepp nlohmann-json wxGTK32 icu pugixml gtk3 gtkspell3 hicolor-icon-theme ];
 
   propagatedBuildInputs = [ gettext ];
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     "--without-cld2"
     "--without-cpprest"
     "--with-boost-libdir=${boost.out}/lib"
-    "CPPFLAGS=-I${nlohmann_json}/include/nlohmann/"
+    "CPPFLAGS=-I${nlohmann-json}/include/nlohmann/"
     "LDFLAGS=-llucene++"
   ];
 
