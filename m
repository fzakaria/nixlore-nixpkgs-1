From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] skim: format with nixfmt
Date: Sun, 01 Dec 2024 05:08:49 +0000
Message-ID: <360665.patch.43afe45c4a82@nixpkgs.nixlore.dev>
In-Reply-To: <360665@nixpkgs.nixlore.dev>
References: <360665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360665/commits/43afe45c4a8279a0e0df11ca17179987bc45c30e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skim/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 4e09f021cc5f..979b011a3544 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchCrate
-, rustPlatform
-, installShellFiles
+{
+  lib,
+  stdenv,
+  fetchCrate,
+  installShellFiles,
+  rustPlatform,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,7 +17,10 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  outputs = [ "out" "vim" ];
+  outputs = [
+    "out"
+    "vim"
+  ];
 
   cargoHash = "sha256-jBcgoWbmBOgU7M71lr4OXOe2S6NAXl+I8D+ZtT45Vos=";
 
@@ -49,7 +53,7 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line fuzzy finder written in Rust";
     homepage = "https://github.com/lotabout/skim";
     license = licenses.mit;
-    mainProgram = "sk";
     maintainers = with maintainers; [ dywedir ];
+    mainProgram = "sk";
   };
 }
