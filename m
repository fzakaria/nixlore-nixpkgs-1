From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windmill: 1.474.0 -> 1.475.0
Date: Sun, 09 Mar 2025 18:00:02 +0000
Message-ID: <388489.patch.5dd73e9bf062@nixpkgs.nixlore.dev>
In-Reply-To: <388489@nixpkgs.nixlore.dev>
References: <388489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388489/commits/5dd73e9bf06236c8f021e6daa30b31f0bc94e2d2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index 47d9fea138a2..2eba2aadfca3 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -48,13 +48,13 @@
 
 let
   pname = "windmill";
-  version = "1.474.0";
+  version = "1.475.0";
 
   src = fetchFromGitHub {
     owner = "windmill-labs";
     repo = "windmill";
     rev = "v${version}";
-    hash = "sha256-9BtItmqyW4NbG4istssAYn4CWlfYAv33CE1enL+5LtE=";
+    hash = "sha256-ycpw+Amir6maF1Z+W+Y5iBrtZNMUXbZuEuriAHTVCOA=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -189,7 +189,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     sourceRoot = "${src.name}/frontend";
 
-    npmDepsHash = "sha256-liWoAgAIgU8+J1x2mR7bGl9MOpCuGIf0Qa1nEouFnBU=";
+    npmDepsHash = "sha256-1rWbHDySfMtRq7aHnFNAuYXzcnHkmPe03cHiBh584GA=";
 
     # without these you get a
     # FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
