From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dev86: reformat
Date: Fri, 20 Dec 2024 22:57:30 +0000
Message-ID: <366951.patch.33ca23f6f5ad@nixpkgs.nixlore.dev>
In-Reply-To: <366951@nixpkgs.nixlore.dev>
References: <366951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366951/commits/33ca23f6f5ad343e21bf4f3f6538f9507a1feb45
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dev86/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/dev86/package.nix b/pkgs/by-name/de/dev86/package.nix
index de9a258469cb..bed0d6c26456 100644
--- a/pkgs/by-name/de/dev86/package.nix
+++ b/pkgs/by-name/de/dev86/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, stdenv
-, fetchFromGitea
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,10 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://codeberg.org/jbruchon/dev86";
-    description =
-      "C compiler, assembler and linker environment for the production of 8086 executables";
+    description = "C compiler, assembler and linker environment for the production of 8086 executables";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres sigmasquadron ];
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      sigmasquadron
+    ];
     platforms = lib.platforms.linux;
   };
 })
