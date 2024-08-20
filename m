From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] windowmaker: nixfmt-rfc-style
Date: Tue, 20 Aug 2024 01:10:50 +0000
Message-ID: <335961.patch.d5b944055b3d@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/d5b944055b3dc95aa1222d48d03b7859e4ed87e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windowmaker/package.nix | 45 +++++++++++++------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 05984f472185..2a4fe5323ebe 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -1,25 +1,26 @@
-{ lib
-, stdenv
-, fetchFromRepoOrCz
-, autoreconfHook
-, callPackage
-, pkg-config
-, imagemagick
-, libX11
-, libXext
-, libXft
-, libXinerama
-, libXmu
-, libXpm
-, libXrandr
-, libXres
-, libexif
-, libjpeg
-, libpng
-, libtiff
-, giflib
-, libwebp
-, pango
+{
+  lib,
+  stdenv,
+  fetchFromRepoOrCz,
+  autoreconfHook,
+  callPackage,
+  pkg-config,
+  imagemagick,
+  libX11,
+  libXext,
+  libXft,
+  libXinerama,
+  libXmu,
+  libXpm,
+  libXrandr,
+  libXres,
+  libexif,
+  libjpeg,
+  libpng,
+  libtiff,
+  giflib,
+  libwebp,
+  pango,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
