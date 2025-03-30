From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golden-cheetah-bin: 3.7DEV2410 -> 3.7
Date: Sun, 30 Mar 2025 10:48:42 +0000
Message-ID: <394573.patch.7bc315386353@nixpkgs.nixlore.dev>
In-Reply-To: <394573@nixpkgs.nixlore.dev>
References: <394573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394573/commits/7bc3153863532eb683a6b91e916bce440c54ff32
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/go/golden-cheetah-bin/darwin.nix  | 2 +-
 pkgs/by-name/go/golden-cheetah-bin/linux.nix   | 2 +-
 pkgs/by-name/go/golden-cheetah-bin/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
index da1c3976fafd..082439e61478 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.dmg";
-    hash = "sha256-GGe8pGf16FWqN9uaStnGOtOeKDB44VBD7QwHkaZb7wY=";
+    hash = "sha256-AA9J3wyz2huLSGVvjA/st1kb6aDT6uQA1Ut21S1GU2M=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/go/golden-cheetah-bin/linux.nix b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
index 11a13e5f461b..f37a78c302d2 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/linux.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
@@ -13,7 +13,7 @@ appimageTools.wrapType2 rec {
     ;
   src = fetchurl {
     url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.AppImage";
-    hash = "sha256-S1YDg7opoYflL/3h+lP1SNwXpJHaN3+iE3waSjWtN6o=";
+    hash = "sha256-teWMDChmC2oWG3UJWTtHVXzIzi2khdkzMkMDFTTI6w8=";
   };
 
   extraPkgs = pkgs: [
diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix
index a01685df7974..43468179bff4 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/package.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/package.nix
@@ -6,7 +6,7 @@
 
 let
   pname = "golden-cheetah";
-  version = "3.7-DEV2410";
+  version = "3.7";
 
   commonMeta = {
     description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
