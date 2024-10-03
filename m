From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slweb: format
Date: Thu, 03 Oct 2024 09:38:19 +0000
Message-ID: <346125.patch.246b34faee50@nixpkgs.nixlore.dev>
In-Reply-To: <346125@nixpkgs.nixlore.dev>
References: <346125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346125/commits/246b34faee50dc99bf9ef2d3d80df8a05aed272c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slweb/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sl/slweb/package.nix b/pkgs/by-name/sl/slweb/package.nix
index f71a0d61c2a5..c76aef4d0fe4 100644
--- a/pkgs/by-name/sl/slweb/package.nix
+++ b/pkgs/by-name/sl/slweb/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, redo-apenwarr
-, testers
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  redo-apenwarr,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,12 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
     package = finalAttrs.finalPackage;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Static website generator which aims at being simplistic";
     homepage = "https://strahinja.srht.site/slweb/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "slweb";
   };
 })
