From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] limine: reformat
Date: Tue, 10 Sep 2024 19:52:01 +0000
Message-ID: <341087.patch.4ee79f4f1c6c@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087/commits/4ee79f4f1c6c02a4e07251d3af1ae921537b06dd
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 92d62030ae79..14e0c5c8f301 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -2,13 +2,13 @@
 
 {
   # Helpers
-  stdenv
-, fetchurl
-, lib
-, # Dependencies
-  llvmPackages
-, mtools
-, nasm
+  stdenv,
+  fetchurl,
+  lib,
+  # Dependencies
+  llvmPackages,
+  mtools,
+  nasm,
 }:
 
 let
@@ -40,9 +40,17 @@ stdenv.mkDerivation {
     "--enable-all"
   ];
 
-  installFlags = [ "destdir=$out" "manprefix=/share" ];
+  installFlags = [
+    "destdir=$out"
+    "manprefix=/share"
+  ];
 
-  outputs = [ "out" "doc" "dev" "man" ];
+  outputs = [
+    "out"
+    "doc"
+    "dev"
+    "man"
+  ];
 
   meta = with lib; {
     homepage = "https://limine-bootloader.org/";
