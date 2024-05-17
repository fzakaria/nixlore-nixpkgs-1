From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] blockattack: nixfmt
Date: Fri, 17 May 2024 18:21:40 +0000
Message-ID: <312500.patch.abaecccc88da@nixpkgs.nixlore.dev>
In-Reply-To: <312500@nixpkgs.nixlore.dev>
References: <312500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312500/commits/abaecccc88dae6bcd6b5fcc47702f1929a263b58
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockattack/package.nix | 31 +++++++++++++------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/bl/blockattack/package.nix b/pkgs/by-name/bl/blockattack/package.nix
index ce94ef1d72ed..415ba325d55d 100644
--- a/pkgs/by-name/bl/blockattack/package.nix
+++ b/pkgs/by-name/bl/blockattack/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, SDL2
-, SDL2_image
-, SDL2_mixer
-, SDL2_ttf
-, boost
-, cmake
-, fetchFromGitHub
-, gettext
-, gitUpdater
-, ninja
-, physfs
-, pkg-config
-, stdenv
-, zip
+{
+  lib,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+  boost,
+  cmake,
+  fetchFromGitHub,
+  gettext,
+  gitUpdater,
+  ninja,
+  physfs,
+  pkg-config,
+  stdenv,
+  zip,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
