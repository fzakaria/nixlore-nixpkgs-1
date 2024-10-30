From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-cli: 3.67.1 -> 3.69.3
Date: Wed, 30 Oct 2024 00:37:25 +0000
Message-ID: <352241.patch.17bef589002b@nixpkgs.nixlore.dev>
In-Reply-To: <352241@nixpkgs.nixlore.dev>
References: <352241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352241/commits/17bef589002ba5f4e89655141078c1d20fca946a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shopify-cli/package-lock.json | 12 ++++++------
 pkgs/by-name/sh/shopify-cli/package.json      |  4 ++--
 pkgs/by-name/sh/shopify-cli/package.nix       |  4 ++--
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sh/shopify-cli/package-lock.json b/pkgs/by-name/sh/shopify-cli/package-lock.json
index 791b8cf7a175..7ed9710de6eb 100644
--- a/pkgs/by-name/sh/shopify-cli/package-lock.json
+++ b/pkgs/by-name/sh/shopify-cli/package-lock.json
@@ -1,14 +1,14 @@
 {
   "name": "shopify",
-  "version": "3.67.1",
+  "version": "3.69.3",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "shopify",
-      "version": "3.67.1",
+      "version": "3.69.3",
       "dependencies": {
-        "@shopify/cli": "3.67.1"
+        "@shopify/cli": "3.69.3"
       },
       "bin": {
         "shopify": "node_modules/@shopify/cli/bin/run.js"
@@ -480,9 +480,9 @@
       }
     },
     "node_modules/@shopify/cli": {
-      "version": "3.67.1",
-      "resolved": "https://registry.npmjs.org/@shopify/cli/-/cli-3.67.1.tgz",
-      "integrity": "sha512-yThhhrfV4M9cAx8Ng5DPoxEemtPtiIur1jiVJBp8cuooJMTHvjANZ3eOcs9xeKGb5BMzoseZ1jR5Gh8MYGCjQQ==",
+      "version": "3.69.3",
+      "resolved": "https://registry.npmjs.org/@shopify/cli/-/cli-3.69.3.tgz",
+      "integrity": "sha512-tc7gH5EOgDvAuSGazTP4zl0Yj4547gwypyDzmUfxb15PExMpj7lMyIQujKyAGwEfu1+LRF3K13Hfgib1sqvUUQ==",
       "license": "MIT",
       "os": [
         "darwin",
diff --git a/pkgs/by-name/sh/shopify-cli/package.json b/pkgs/by-name/sh/shopify-cli/package.json
index 288f3e31876a..d4515de77622 100644
--- a/pkgs/by-name/sh/shopify-cli/package.json
+++ b/pkgs/by-name/sh/shopify-cli/package.json
@@ -1,11 +1,11 @@
 {
   "name": "shopify",
-  "version": "3.67.1",
+  "version": "3.69.3",
   "private": true,
   "bin": {
     "shopify": "node_modules/@shopify/cli/bin/run.js"
   },
   "dependencies": {
-    "@shopify/cli": "3.67.1"
+    "@shopify/cli": "3.69.3"
   }
 }
diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index b0c74741be1e..b49e430de8be 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -1,6 +1,6 @@
 { buildNpmPackage, lib, testers, shopify-cli }:
 let
-  version = "3.67.1";
+  version = "3.69.3";
 in
 buildNpmPackage {
   pname = "shopify";
@@ -14,7 +14,7 @@ buildNpmPackage {
     ];
   };
 
-  npmDepsHash = "sha256-jb87K1tCMYgWrsAgzvdHW8ChB+dvc9yNM0hqajy8Rbo=";
+  npmDepsHash = "sha256-QhbOKOs/0GEOeySG4uROzgtD4o7C+6tS/TAaPcmC3xk=";
   dontNpmBuild = true;
 
   passthru = {
