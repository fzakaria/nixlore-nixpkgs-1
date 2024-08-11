From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wlx-overlay-s: format using nixfmt
Date: Sun, 11 Aug 2024 14:26:34 +0000
Message-ID: <333924.patch.41908b4abb51@nixpkgs.nixlore.dev>
In-Reply-To: <333924@nixpkgs.nixlore.dev>
References: <333924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333924/commits/41908b4abb51b73a7f306dd885dd09871574d9c7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/wl/wlx-overlay-s/package.nix | 49 ++++++++++++-----------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
index 16dd0efc0f96..411d83799b99 100644
--- a/pkgs/by-name/wl/wlx-overlay-s/package.nix
+++ b/pkgs/by-name/wl/wlx-overlay-s/package.nix
@@ -1,23 +1,26 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, alsa-lib
-, dbus
-, fontconfig
-, libxkbcommon
-, makeWrapper
-, nix-update-script
-, openvr
-, openxr-loader
-, pipewire
-, pkg-config
-, pulseaudio
-, shaderc
-, testers
-, wayland
-, wlx-overlay-s
-, xorg
+{
+  alsa-lib,
+  dbus,
+  fetchFromGitHub,
+  fontconfig,
+  lib,
+  libX11,
+  libXext,
+  libXrandr,
+  libxkbcommon,
+  makeWrapper,
+  nix-update-script,
+  openvr,
+  openxr-loader,
+  pipewire,
+  pkg-config,
+  pulseaudio,
+  rustPlatform,
+  shaderc,
+  stdenv,
+  testers,
+  wayland,
+  wlx-overlay-s,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -56,9 +59,9 @@ rustPlatform.buildRustPackage rec {
     openvr
     openxr-loader
     pipewire
-    xorg.libX11
-    xorg.libXext
-    xorg.libXrandr
+    libX11
+    libXext
+    libXrandr
   ];
 
   env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
