From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copilot-language-server: 1.273.0 -> 1.275.0
Date: Tue, 25 Feb 2025 12:44:53 +0000
Message-ID: <385006.patch.93d916172d27@nixpkgs.nixlore.dev>
In-Reply-To: <385006@nixpkgs.nixlore.dev>
References: <385006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385006/commits/93d916172d270eb6c183ae72ce16b2bc32661f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package-lock.json | 4 ++--
 pkgs/by-name/co/copilot-language-server/package.nix       | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package-lock.json b/pkgs/by-name/co/copilot-language-server/package-lock.json
index f4da1e9b8493..9f08fecf4535 100644
--- a/pkgs/by-name/co/copilot-language-server/package-lock.json
+++ b/pkgs/by-name/co/copilot-language-server/package-lock.json
@@ -1,12 +1,12 @@
 {
     "name": "@github/copilot-language-server",
-    "version": "1.273.0",
+    "version": "1.275.0",
     "lockfileVersion": 3,
     "requires": true,
     "packages": {
         "": {
             "name": "@github/copilot-language-server",
-            "version": "1.273.0",
+            "version": "1.275.0",
             "license": "https://docs.github.com/en/site-policy/github-terms/github-terms-for-additional-products-and-features",
             "dependencies": {
                 "vscode-languageserver-protocol": "^3.17.5"
diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 0cd5871096d4..6aa4b6aa92de 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "copilot-language-server";
-  version = "1.273.0";
+  version = "1.275.0";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@github/copilot-language-server/-/copilot-language-server-${version}.tgz";
-    hash = "sha256-S3LhyNg8sSJPl+vnMir4AbyerORz0b1S7JyjCeoXW2E=";
+    hash = "sha256-OVqtwz9T5vSYAZc8nof0jXn7H40i1r7SAS6jK4xeSlo=";
   };
 
-  npmDepsHash = "sha256-ikITGNY6a6SKOSTBU9q4sQMX51mOxMix+a1Bt+h9wGw=";
+  npmDepsHash = "sha256-PLX/mN7xu8gMh2BkkyTncP3+rJ3nBmX+pHxl0ONXbe4=";
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
