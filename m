From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manicode: 1.0.99 -> 1.0.101
Date: Tue, 10 Dec 2024 11:38:55 +0000
Message-ID: <363885.patch.0f8b6ae0d5b7@nixpkgs.nixlore.dev>
In-Reply-To: <363885@nixpkgs.nixlore.dev>
References: <363885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363885/commits/0f8b6ae0d5b789f087dc69859f5be9d75c611487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manicode/package-lock.json | 8 ++++----
 pkgs/by-name/ma/manicode/package.nix       | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/manicode/package-lock.json b/pkgs/by-name/ma/manicode/package-lock.json
index a0af8d82c4f5..74093995ff0f 100644
--- a/pkgs/by-name/ma/manicode/package-lock.json
+++ b/pkgs/by-name/ma/manicode/package-lock.json
@@ -5,7 +5,7 @@
   "packages": {
     "": {
       "dependencies": {
-        "manicode": "^1.0.99"
+        "manicode": "^1.0.101"
       }
     },
     "node_modules/@types/diff": {
@@ -355,9 +355,9 @@
       "license": "MIT"
     },
     "node_modules/manicode": {
-      "version": "1.0.99",
-      "resolved": "https://registry.npmjs.org/manicode/-/manicode-1.0.99.tgz",
-      "integrity": "sha512-nPcFII4HyMUJJuCCVRqrt6o5ogyBcB6/SRFeUtyg2vUZyO26KMGD0v+2VHfc/L7IUSHoaAsd8OeNGWdkixg8tw==",
+      "version": "1.0.101",
+      "resolved": "https://registry.npmjs.org/manicode/-/manicode-1.0.101.tgz",
+      "integrity": "sha512-yoH1CGXGe6YWlZsCNAdNxUMzvt1H8Wfz93ipqipVRo/d283EHeRGWp9eaP/cU/Mn/FBwpeJIoXXBMaRtwpd1PA==",
       "license": "MIT",
       "dependencies": {
         "@types/diff": "5.2.1",
diff --git a/pkgs/by-name/ma/manicode/package.nix b/pkgs/by-name/ma/manicode/package.nix
index fc2903f2685f..8c5fe89e5e4f 100644
--- a/pkgs/by-name/ma/manicode/package.nix
+++ b/pkgs/by-name/ma/manicode/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "manicode";
-  version = "1.0.99";
+  version = "1.0.101";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/manicode/-/manicode-${version}.tgz";
-    hash = "sha256-LVTh8yOfP92zGSdxLpThC+U9E8cBjoL0+iMQOldNO8A=";
+    hash = "sha256-9cRKHF34Wt5tmvPuuChN2tEncfNDrXIIU+i6iHe6y+I=";
   };
 
-  npmDepsHash = "sha256-MAm/FE8M6BBDZD5Fy2k6GcM5Qv35jNeUwHcemmbUj/A=";
+  npmDepsHash = "sha256-b5BQBRO6MOqGKMwrFHyhauHm+gWsqKntkIJZw2jTFkA=";
 
   postPatch = ''
     cp ${./package-lock.json} package-lock.json
