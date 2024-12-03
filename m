From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] eintopf: reformat
Date: Tue, 03 Dec 2024 13:34:21 +0000
Message-ID: <361451.patch.d77a5faf26c6@nixpkgs.nixlore.dev>
In-Reply-To: <361451@nixpkgs.nixlore.dev>
References: <361451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361451/commits/d77a5faf26c6a22ff5670c741b532f20e05b45c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ca183731c4d0eb61b7b5cd4596cf856744c1d61)
---
 pkgs/by-name/ei/eintopf/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ei/eintopf/package.nix b/pkgs/by-name/ei/eintopf/package.nix
index 50e4b4202321..8cb08bc68d56 100644
--- a/pkgs/by-name/ei/eintopf/package.nix
+++ b/pkgs/by-name/ei/eintopf/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, buildGoModule
-, fetchFromGitea
-, callPackage
-, nixosTests
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  callPackage,
+  nixosTests,
 }:
 
 let
@@ -44,12 +45,11 @@ buildGoModule rec {
     inherit (nixosTests) eintopf;
   };
 
-  meta = with lib; {
+  meta = {
     description = "A calendar for Stuttgart, showing events, groups and places";
     homepage = "https://codeberg.org/Klasse-Methode/eintopf";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ onny ];
-    platforms = platforms.unix;
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = lib.platforms.unix;
   };
 }
-
