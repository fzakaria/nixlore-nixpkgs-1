From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wmii: format using nixfmt
Date: Thu, 14 Nov 2024 19:10:08 +0000
Message-ID: <355970.patch.b5b65f013a6d@nixpkgs.nixlore.dev>
In-Reply-To: <355970@nixpkgs.nixlore.dev>
References: <355970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355970/commits/b5b65f013a6dacabaf0cb722fe75710bd2892b7c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 143be24f0d566909dd0a9c8daec6a2815e0013f3)
---
 pkgs/by-name/wm/wmii/package.nix | 35 ++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index b5a94ed955dc..a06ba8cad5fb 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -1,17 +1,19 @@
-{ lib, stdenv
-, fetchFromGitHub
-, dash
-, libX11
-, libXext
-, libXft
-, libXinerama
-, libXrandr
-, libXrender
-, libixp
-, pkg-config
-, txt2tags
-, unzip
-, which
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  dash,
+  libX11,
+  libXext,
+  libXft,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  libixp,
+  pkg-config,
+  txt2tags,
+  unzip,
+  which,
 }:
 
 stdenv.mkDerivation rec {
@@ -48,7 +50,10 @@ stdenv.mkDerivation rec {
     rm -rf $out/lib/python* $out/etc/wmii-hg/python
   '';
 
-  nativeBuildInputs = [ pkg-config unzip ];
+  nativeBuildInputs = [
+    pkg-config
+    unzip
+  ];
   buildInputs = [
     dash
     libX11
