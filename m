From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] cosmic-player: format
Date: Fri, 26 Jul 2024 12:54:11 +0000
Message-ID: <330167.patch.b02b3f915a4b@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/b02b3f915a4be4e6b813ce95fa5b8c5cf37c5b11
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cameron Dugan <Cameron.s.dugan@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 29 ++++++++++++-----------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 0c37bd4c444b..e3226605d941 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, makeBinaryWrapper
-, alsa-lib
-, cosmic-icons
-, ffmpeg
-, llvmPackages
-, just
-, pkg-config
-, libxkbcommon
-, wayland
-, xorg
+{ 
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  makeBinaryWrapper,
+  alsa-lib,
+  cosmic-icons,
+  ffmpeg,
+  llvmPackages,
+  just,
+  pkg-config,
+  libxkbcommon,
+  wayland,
+  xorg,
 }:
 
 rustPlatform.buildRustPackage rec {
