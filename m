From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] iina: format with nixfmt-rfc-style
Date: Fri, 07 Jun 2024 10:50:35 +0000
Message-ID: <317983.patch.05ff24526179@nixpkgs.nixlore.dev>
In-Reply-To: <317983@nixpkgs.nixlore.dev>
References: <317983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317983/commits/05ff245261795dc6634088555361a8792895b58a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ea8729f12371422e602730c726360c43179f692)
---
 pkgs/by-name/ii/iina/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index bb91238521ff..d2c19a077ff9 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, fetchurl
-, stdenvNoCC
-, undmg
-, nix-update-script
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  undmg,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -30,7 +31,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "The modern media player for macOS";
     homepage = "https://iina.io/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ arkivm donteatoreo stepbrobd ];
+    maintainers = with lib.maintainers; [
+      arkivm
+      donteatoreo
+      stepbrobd
+    ];
     mainProgram = "iina";
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
