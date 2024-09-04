From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uglify-js: 3.18.0 -> 3.19.3
Date: Wed, 04 Sep 2024 01:05:31 +0000
Message-ID: <339380.patch.b829051ea497@nixpkgs.nixlore.dev>
In-Reply-To: <339380@nixpkgs.nixlore.dev>
References: <339380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339380/commits/b829051ea4976b8558cc0a41b596b273d8df5311
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uglify-js/package-lock.json | 4 ++--
 pkgs/by-name/ug/uglify-js/package.nix       | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ug/uglify-js/package-lock.json b/pkgs/by-name/ug/uglify-js/package-lock.json
index 961c9ef4314f..4725496e9840 100644
--- a/pkgs/by-name/ug/uglify-js/package-lock.json
+++ b/pkgs/by-name/ug/uglify-js/package-lock.json
@@ -1,12 +1,12 @@
 {
   "name": "uglify-js",
-  "version": "3.18.0",
+  "version": "3.19.3",
   "lockfileVersion": 3,
   "requires": true,
   "packages": {
     "": {
       "name": "uglify-js",
-      "version": "3.18.0",
+      "version": "3.19.3",
       "license": "BSD-2-Clause",
       "bin": {
         "uglifyjs": "bin/uglifyjs"
diff --git a/pkgs/by-name/ug/uglify-js/package.nix b/pkgs/by-name/ug/uglify-js/package.nix
index 910ce0dc4e2e..b664a63046ba 100644
--- a/pkgs/by-name/ug/uglify-js/package.nix
+++ b/pkgs/by-name/ug/uglify-js/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage rec {
   pname = "uglify-js";
-  version = "3.18.0";
+  version = "3.19.3";
 
   src = fetchFromGitHub {
     owner = "mishoo";
     repo = "UglifyJS";
     rev = "v${version}";
-    hash = "sha256-m+OEcvWEk4RX0C4re9TFZpkcBvSwl7qfIM+56t100ws=";
+    hash = "sha256-sMLQSB1+ux/ya/J22KGojlAxWhtPQdk22KdHy43zdyg=";
   };
 
-  npmDepsHash = "sha256-iLWmNifHpVvFSFXkfItVpGlh6za9T9wSr1Af4CQQSGM=";
+  npmDepsHash = "sha256-/Xb8DT7vSzZPEd+Z+z1BlFnrOeOwGP+nGv2K9iz6lKI=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
