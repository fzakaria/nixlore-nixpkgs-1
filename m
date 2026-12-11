From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsloth-desktop: 0.1.926-beta -> 0.1.933-beta
Date: Fri, 11 Dec 2026 16:38:46 +0000
Message-ID: <600900.patch.2d19665cced4@nixpkgs.nixlore.dev>
In-Reply-To: <600900@nixpkgs.nixlore.dev>
References: <600900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600900/commits/2d19665cced4b2068a89996a84e52f91a353be4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsloth-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index b9b68d4e38be..5a30523b518b 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "0.1.926-beta";
+  version = "0.1.933-beta";
 
   unsloth-desktop-unwrapped = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "unsloth-desktop-unwrapped";
@@ -34,19 +34,19 @@ let
       owner = "unslothai";
       repo = "unsloth";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-ogow3FEmpT3XYJ3sr8+CaYV5JSSu282g94NPKN70Lxc=";
+      hash = "sha256-ipSm1pO/hSJ1FtLbvba7cg2oCh1ca23osqWVLCSmv4w=";
     };
 
     cargoRoot = "studio/src-tauri";
     buildAndTestSubdir = finalAttrs.cargoRoot;
-    cargoHash = "sha256-0G1XDtSTvVNDrOAITnnH2u4IEakrJpKnv/SIBPr8JWc=";
+    cargoHash = "sha256-qC83oYU0LZuNaCvEnqL+g+lz/ZhWRhn3rmFYidyVs8A=";
 
     npmRoot = "studio/frontend";
     npmDeps = fetchNpmDeps {
       name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
       inherit (finalAttrs) src;
       sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-      hash = "sha256-X3rn47RhnT79HsPs+3F4KCod16/zWM8rIOpF7sAaIyM=";
+      hash = "sha256-if/lxGbYglDZZFG35A41Zb7tF3pTXi/LWrWlcnyxuZI=";
     };
 
     cargoBuildFlags = [
