From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tinyemu: nixfmt-rfc-style
Date: Mon, 05 Aug 2024 13:20:23 +0000
Message-ID: <332482.patch.670188a7742c@nixpkgs.nixlore.dev>
In-Reply-To: <332482@nixpkgs.nixlore.dev>
References: <332482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332482/commits/670188a7742c96566859f87ae9a43818624c7000
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/tinyemu/default.nix             | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/emulators/tinyemu/default.nix b/pkgs/applications/emulators/tinyemu/default.nix
index f9591033a3d3..b36a0462c9d1 100644
--- a/pkgs/applications/emulators/tinyemu/default.nix
+++ b/pkgs/applications/emulators/tinyemu/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchurl
-, SDL
-, curl
-, openssl
+{
+  lib,
+  stdenv,
+  fetchurl,
+  SDL,
+  curl,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,9 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-voNR8hIYGbMXL87c5csYJvoSyH2ht+2Y8mnT6AKgVVU=";
   };
 
-  nativeBuildInputs = [
-    SDL
-  ];
+  nativeBuildInputs = [ SDL ];
 
   buildInputs = [
     SDL
@@ -60,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
       - Small code, easy to modify, few external dependancies
       - Javascript version running Linux and Windows 2000.
     '';
-    license = with lib.licenses; [ mit bsd2 ];
+    license = with lib.licenses; [
+      mit
+      bsd2
+    ];
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
   };
