From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proksi: 0.5.3-unstable-2025-05-12 -> 0.5.3-unstable-2025-05-19
Date: Sun, 01 Jun 2025 01:50:49 +0000
Message-ID: <412804.patch.ab458dba3a88@nixpkgs.nixlore.dev>
In-Reply-To: <412804@nixpkgs.nixlore.dev>
References: <412804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412804/commits/ab458dba3a88c47617aed0072ac30e36a08ac434
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78fb1e343ea78651f01025f6088ddf83ac6e995a)
---
 pkgs/by-name/pr/proksi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proksi/package.nix b/pkgs/by-name/pr/proksi/package.nix
index 5b4b9ad89364..15e9af128929 100644
--- a/pkgs/by-name/pr/proksi/package.nix
+++ b/pkgs/by-name/pr/proksi/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proksi";
-  version = "0.5.3-unstable-2025-05-12";
+  version = "0.5.3-unstable-2025-05-19";
 
   src = fetchFromGitHub {
     owner = "luizfonseca";
     repo = "proksi";
-    rev = "da697ae58c515759b710b93ea1d2065a6ae07443";
-    hash = "sha256-maoiQc8s+gGC/xqyii/KsYZmF9li8VjyizBqlGq7H0c=";
+    rev = "4e31e5223dd4a8e3b955fbfa6c895c94c834e5aa";
+    hash = "sha256-7NeRU+VJf2HvT7PRmryhE8u56/PoKvKtGGuZTCujGNQ=";
   };
 
   postPatch = ''
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Mmq68jk4EK3J8wnnqznAgcggoFv0iSStlnUwmumRFmQ=";
+  cargoHash = "sha256-jypYyXN9caTax+11shkJJfEEPtoq4RILWjffm/3ymzE=";
 
   nativeBuildInputs = [
     pkg-config
