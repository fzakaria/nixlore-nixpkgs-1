From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] niri: format with nixfmt
Date: Tue, 08 Oct 2024 05:40:35 +0000
Message-ID: <347232.patch.6521bf431833@nixpkgs.nixlore.dev>
In-Reply-To: <347232@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232/commits/6521bf431833332e68708220562d469792b3d39a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri/package.nix | 45 ++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 3748f3dbf819..d5bcb5ef987b 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -1,22 +1,23 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, nix-update-script
-, pkg-config
-, libdisplay-info
-, libxkbcommon
-, pango
-, pipewire
-, seatd
-, stdenv
-, wayland
-, systemd
-, libinput
-, mesa
-, fontconfig
-, libglvnd
-, autoPatchelfHook
-, clang
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  libdisplay-info,
+  libxkbcommon,
+  pango,
+  pipewire,
+  seatd,
+  stdenv,
+  wayland,
+  systemd,
+  libinput,
+  mesa,
+  fontconfig,
+  libglvnd,
+  autoPatchelfHook,
+  clang,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -86,7 +87,11 @@ rustPlatform.buildRustPackage rec {
     description = "Scrollable-tiling Wayland compositor";
     homepage = "https://github.com/YaLTeR/niri";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ iogamaster foo-dogsquared sodiboo ];
+    maintainers = with maintainers; [
+      iogamaster
+      foo-dogsquared
+      sodiboo
+    ];
     mainProgram = "niri";
     platforms = platforms.linux;
   };
