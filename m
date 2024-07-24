From: "Lenivaya" <danylo.osipchuk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skippy-xd: 0.7.2 -> 0.8.0
Date: Wed, 24 Jul 2024 17:22:06 +0000
Message-ID: <329703.patch.f7f73482d1d3@nixpkgs.nixlore.dev>
In-Reply-To: <329703@nixpkgs.nixlore.dev>
References: <329703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329703/commits/f7f73482d1d33c7c1eff0e108f31b1b707c0615c
X-GitHub-Login: cureforpain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/skippy-xd/default.nix | 33 ++++++++++++++--------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/X11/skippy-xd/default.nix b/pkgs/tools/X11/skippy-xd/default.nix
index 27ee6ba88f30..38a4457b38e1 100644
--- a/pkgs/tools/X11/skippy-xd/default.nix
+++ b/pkgs/tools/X11/skippy-xd/default.nix
@@ -1,25 +1,26 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, xorgproto
-, libX11
-, libXft
-, libXcomposite
-, libXdamage
-, libXext
-, libXinerama
-, libjpeg
-, giflib
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  xorgproto,
+  libX11,
+  libXft,
+  libXcomposite,
+  libXdamage,
+  libXext,
+  libXinerama,
+  libjpeg,
+  giflib,
+  pkg-config,
 }:
 stdenv.mkDerivation rec {
   pname = "skippy-xd";
-  version = "0.7.2";
+  version = "0.8.0";
   src = fetchFromGitHub {
     owner = "felixfung";
     repo = "skippy-xd";
-    rev = "e033b9ea80b5bbe922b05c64ed6ba0bf31c3acf6";
-    hash = "sha256-DsoRxbAF0DitgxknJVHDWH7VL5hWMhwH9I6m1SyItMM=";
+    rev = "30da57cb59ccf77f766718f7d533ddbe533ba241";
+    hash = "sha256-YBUDbI1SHsBI/fA3f3W1sPu3wXSodMbTGvAMqOz7RCM=";
   };
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
