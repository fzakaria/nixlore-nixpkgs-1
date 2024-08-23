From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bwbasic: format with nixfmt-rfc-style
Date: Fri, 23 Aug 2024 09:03:06 +0000
Message-ID: <336730.patch.5e0698df32f1@nixpkgs.nixlore.dev>
In-Reply-To: <336730@nixpkgs.nixlore.dev>
References: <336730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336730/commits/5e0698df32f177ddcfb1e9ee6498b48600b7a0b7
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bwbasic/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/bwbasic/default.nix b/pkgs/development/interpreters/bwbasic/default.nix
index 1507881872a0..7265a5165d9e 100644
--- a/pkgs/development/interpreters/bwbasic/default.nix
+++ b/pkgs/development/interpreters/bwbasic/default.nix
@@ -1,4 +1,10 @@
-{ lib, gccStdenv, dos2unix, fetchurl, unzip }:
+{
+  lib,
+  gccStdenv,
+  dos2unix,
+  fetchurl,
+  unzip,
+}:
 
 gccStdenv.mkDerivation (finalAttrs: {
   pname = "bwbasic";
@@ -9,7 +15,10 @@ gccStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7hju+rftka0a1QzKsz6wOMSr11NZXhmYKJCGfygjOfE=";
   };
 
-  nativeBuildInputs = [ dos2unix unzip ];
+  nativeBuildInputs = [
+    dos2unix
+    unzip
+  ];
 
   unpackPhase = ''
     unzip $src
