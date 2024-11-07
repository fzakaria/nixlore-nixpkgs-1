From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manicode: 1.0.94 -> 1.0.99
Date: Thu, 07 Nov 2024 15:20:18 +0000
Message-ID: <354250.patch.8f9b78b0a4c4@nixpkgs.nixlore.dev>
In-Reply-To: <354250@nixpkgs.nixlore.dev>
References: <354250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354250/commits/8f9b78b0a4c4aadb426817950b676b5d27ab01c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manicode/package-lock.json | 8 ++++----
 pkgs/by-name/ma/manicode/package.nix       | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/manicode/package-lock.json b/pkgs/by-name/ma/manicode/package-lock.json
index eae7228779ae..a0af8d82c4f5 100644
--- a/pkgs/by-name/ma/manicode/package-lock.json
+++ b/pkgs/by-name/ma/manicode/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "manicode": "^1.0.94"
+        "manicode": "^1.0.99"
       }
     },
     "node_modules/@types/diff": {
@@ -355,9 +355,9 @@
       "license": "MIT"
     },
     "node_modules/manicode": {
-      "version": "1.0.94",
-      "resolved": "https://registry.npmjs.org/manicode/-/manicode-1.0.94.tgz",
-      "integrity": "sha512-61mCaweUCEpD6fvM898wOa0dReRDR1NaQwX3KKfml8OV2RYMXFb7ulo+rWVqQKzhRh/XYJyIUk0SEy4tNgMoFA==",
+      "version": "1.0.99",
+      "resolved": "https://registry.npmjs.org/manicode/-/manicode-1.0.99.tgz",
+      "integrity": "sha512-nPcFII4HyMUJJuCCVRqrt6o5ogyBcB6/SRFeUtyg2vUZyO26KMGD0v+2VHfc/L7IUSHoaAsd8OeNGWdkixg8tw==",
       "license": "MIT",
       "dependencies": {
         "@types/diff": "5.2.1",
diff --git a/pkgs/by-name/ma/manicode/package.nix b/pkgs/by-name/ma/manicode/package.nix
index 6bbb9c8de29c..fc2903f2685f 100644
--- a/pkgs/by-name/ma/manicode/package.nix
+++ b/pkgs/by-name/ma/manicode/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "manicode";
-  version = "1.0.94";
+  version = "1.0.99";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/manicode/-/manicode-${version}.tgz";
-    hash = "sha256-mn3bxZashP4zgCO7pB9yqjZ7uLglTC+pa3ifxlIW4BY=";
+    hash = "sha256-LVTh8yOfP92zGSdxLpThC+U9E8cBjoL0+iMQOldNO8A=";
   };
 
-  npmDepsHash = "sha256-PnySdTtlgZ9J0qIegwgiDoGuqa7/KyUxUpiZ8yepuZI=";
+  npmDepsHash = "sha256-MAm/FE8M6BBDZD5Fy2k6GcM5Qv35jNeUwHcemmbUj/A=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
