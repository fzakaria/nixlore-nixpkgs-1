From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feishin: 0.11.1 -> 0.12.0
Date: Thu, 30 Jan 2025 10:43:25 +0000
Message-ID: <377946.patch.e30b9b8a262f@nixpkgs.nixlore.dev>
In-Reply-To: <377946@nixpkgs.nixlore.dev>
References: <377946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377946/commits/e30b9b8a262ff8cb722067402f2ab299e00c12ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeffvli/feishin/compare/v0.11.1...v0.12.0
Changelog: https://github.com/jeffvli/feishin/releases/tag/v0.12.0
(cherry picked from commit 6ce5063d82750ff4109d025d51a7b275dbddb178)
---
 pkgs/by-name/fe/feishin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index db26c0d6105a..f83ca10e1597 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -11,13 +11,13 @@
 }:
 let
   pname = "feishin";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     rev = "v${version}";
-    hash = "sha256-fHaNluLes25P/mSTSYFt97pC6uKYuBI/3PUHc84zoWg=";
+    hash = "sha256-cyCyiWPXHAIYAUQJVtSlOKq94GLu6DkjYAwQ3kYnnPM=";
   };
 
   electron = electron_31;
@@ -26,7 +26,7 @@ buildNpmPackage {
   inherit pname version;
 
   inherit src;
-  npmDepsHash = "sha256-8xFB47PJpa+3U+Xy+DEdWoW3/f+naFKtLQsDDVgUccA=";
+  npmDepsHash = "sha256-+UQjcqIkdQMtV9MeqWpwe36eYoRiZ4KKDzUydNs6Bqc=";
 
   npmFlags = [ "--legacy-peer-deps" ];
   makeCacheWritable = true;
@@ -60,7 +60,7 @@ buildNpmPackage {
         inherit version;
 
         src = "${src}/release/app";
-        npmDepsHash = "sha256-gufOUBfHTDkIqRTdPqXuuk1ZT0y80y/GyI7ssvHnBYo=";
+        npmDepsHash = "sha256-rsxBvbQz3gSzT2REWm0GcUF+fRk4z+NTTcHSITIByic=";
 
         npmFlags = [ "--ignore-scripts" ];
         dontNpmBuild = true;
