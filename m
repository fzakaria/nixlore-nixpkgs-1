From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1750924878-gfee7d7 -> 0.0.1751760152-g24e802
Date: Sun, 06 Jul 2025 02:38:05 +0000
Message-ID: <422838.patch.67d4f3894b5c@nixpkgs.nixlore.dev>
In-Reply-To: <422838@nixpkgs.nixlore.dev>
References: <422838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422838/commits/67d4f3894b5c40ff81342b49aaa4a0bbaf6d93e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package-lock.json | 10 +++++-----
 pkgs/by-name/am/amp-cli/package.nix       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package-lock.json b/pkgs/by-name/am/amp-cli/package-lock.json
index 172af7d3f9a7..b385032dbfac 100644
--- a/pkgs/by-name/am/amp-cli/package-lock.json
+++ b/pkgs/by-name/am/amp-cli/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "@sourcegraph/amp": "^0.0.1750924878-gfee7d7"
+        "@sourcegraph/amp": "^0.0.1751760152-g24e802"
       }
     },
     "node_modules/@colors/colors": {
@@ -29,9 +29,9 @@
       }
     },
     "node_modules/@sourcegraph/amp": {
-      "version": "0.0.1750924878-gfee7d7",
-      "resolved": "https://registry.npmjs.org/@sourcegraph/amp/-/amp-0.0.1750924878-gfee7d7.tgz",
-      "integrity": "sha512-3TZRSPaQY1eSIyAy4m/wSmW8CUq33r1oZfxguq2IWBLYdud90vPoLgOf6Hl9ZX3bkiLVRiU34oXXMmhb2Z5nzA==",
+      "version": "0.0.1751760152-g24e802",
+      "resolved": "https://registry.npmjs.org/@sourcegraph/amp/-/amp-0.0.1751760152-g24e802.tgz",
+      "integrity": "sha512-DTDb6BWLl8MMYtjFSOqqrQnmh6OmSqaWIwJ2LdISJrvak8AV7EQebo/romdMdhDomE+K3sCdSBRVq8f7mjz/lw==",
       "dependencies": {
         "@vscode/ripgrep": "1.15.11",
         "commander": "^11.1.0",
@@ -43,7 +43,7 @@
         "xdg-basedir": "^5.1.0"
       },
       "bin": {
-        "amp": "dist/amp.js"
+        "amp": "dist/main.js"
       },
       "engines": {
         "node": ">=18"
diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index b996cab50b1e..7506a1741574 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -9,11 +9,11 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1750924878-gfee7d7";
+  version = "0.0.1751760152-g24e802";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@sourcegraph/amp/-/amp-${finalAttrs.version}.tgz";
-    hash = "sha256-scp4Nw6fwn8uB5oLPg6eWkT7+YGFV/B5VlQbbFimsLg=";
+    hash = "sha256-ZRE8cn/iGSUm9X+4uPewFVrEggejV5dHgHiHHrqLZM8=";
   };
 
   postPatch = ''
@@ -45,7 +45,7 @@ buildNpmPackage (finalAttrs: {
     chmod +x bin/amp-wrapper.js
   '';
 
-  npmDepsHash = "sha256-INH8Pulds05pZm6DeaFYfZR+1derav2ZjQC6aPx+8qA=";
+  npmDepsHash = "sha256-Nl3cHVCKv5yAKiAgZCms6psEhE1BWQjKDxl5O/sTZHo=";
 
   propagatedBuildInputs = [
     ripgrep
