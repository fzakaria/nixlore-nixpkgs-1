From: "datNoko" <sepp.niedermann@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] feishin: 0.12.6 -> 0.13.0
Date: Thu, 29 May 2025 10:10:11 +0000
Message-ID: <412033.patch.c929f91e90d6@nixpkgs.nixlore.dev>
In-Reply-To: <412033@nixpkgs.nixlore.dev>
References: <412033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412033/commits/c929f91e90d63d083282949231567b288cff7865
X-GitHub-Login: datNoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 96d7ee142fd4..42d626c14f80 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -11,13 +11,13 @@
 }:
 let
   pname = "feishin";
-  version = "0.12.6";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     rev = "v${version}";
-    hash = "sha256-cnlPks/sJdcxHdIppHn8Q8d2tkwVlPMofQxjdAlBreg=";
+    hash = "sha256-mkH6+G+EwQEKUdE6utk77j6qQd3VYpXWAybWrvyO0eg=";
   };
 
   electron = electron_36;
@@ -26,7 +26,7 @@ buildNpmPackage {
   inherit pname version;
 
   inherit src;
-  npmDepsHash = "sha256-lThh29prT/cHRrp2mEtUW4eeVfCtkk+54EPNUyGHyq8=";
+  npmDepsHash = "sha256-TpVNcLkXsMRDNVJi47JS713vXEGhMuB2UTdOtY/c9nU=";
 
   npmFlags = [ "--legacy-peer-deps" ];
   makeCacheWritable = true;
@@ -60,7 +60,7 @@ buildNpmPackage {
         inherit version;
 
         src = "${src}/release/app";
-        npmDepsHash = "sha256-kEe5HH/oslH8vtAcJuWTOLc0ZQPxlDVMS4U0RpD8enE=";
+        npmDepsHash = "sha256-lGEeXNFBI94auRAH2gvWpMNGOr78nuyuXMzm2unVOg4=";
 
         npmFlags = [ "--ignore-scripts" ];
         dontNpmBuild = true;
