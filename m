From: "Felix Salcher" <dev.felix.salcher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] update formatting
Date: Sun, 15 Jun 2025 15:42:13 +0000
Message-ID: <417003.patch.257ff7152edb@nixpkgs.nixlore.dev>
In-Reply-To: <417003@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003/commits/257ff7152edbbc61507cdab8e76fb1186aa0835c
X-GitHub-Login: salfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessionizer/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/sessionizer/package.nix b/pkgs/by-name/se/sessionizer/package.nix
index dd1f85c4dfcf..c3464c0fe604 100644
--- a/pkgs/by-name/se/sessionizer/package.nix
+++ b/pkgs/by-name/se/sessionizer/package.nix
@@ -1,8 +1,4 @@
-{
-  lib,
-  pkgs,
-  buildGoModule,
-}:
+{ lib, pkgs, buildGoModule, }:
 buildGoModule {
   pname = "sessionizer";
   version = "0.1.4";
@@ -20,13 +16,14 @@ buildGoModule {
 
   proxyVendor = true;
 
-  buildInputs = [pkgs.fzf];
+  buildInputs = [ pkgs.fzf ];
 
   meta = with lib; {
-    description = "Sessionizer helps you to search through your projects and creates custom tmux sessions for them";
+    description =
+      "Sessionizer helps you to search through your projects and creates custom tmux sessions for them";
     homepage = "https://github.com/salfel/sessionizer";
     license = licenses.gpl3;
-    maintainers = with maintainers; [salfel];
+    maintainers = with maintainers; [ salfel ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
