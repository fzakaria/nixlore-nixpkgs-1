From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feishin: 0.10.1 -> 0.11.0
Date: Thu, 10 Oct 2024 12:27:00 +0000
Message-ID: <347725.patch.46719faa3c5d@nixpkgs.nixlore.dev>
In-Reply-To: <347725@nixpkgs.nixlore.dev>
References: <347725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347725/commits/46719faa3c5d02efb5d893670182c86fef196d63
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeffvli/feishin/compare/v0.10.1...v0.11.0
Changelog: https://github.com/jeffvli/feishin/releases/tag/v0.11.0
---
 pkgs/by-name/fe/feishin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index df8f9dc5eb6d..c2e43eb8d3e9 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -11,13 +11,13 @@
 }:
 let
   pname = "feishin";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     rev = "v${version}";
-    hash = "sha256-YdtGhGcG5qVoVa1534NQIbI02gy0pzR9U1PU2lL1u/A=";
+    hash = "sha256-6USYOoXN30sFPEVX5lL4HAXSgKgU6DXsM3fCrxaJIPk=";
   };
 
   electron = electron_31;
@@ -26,7 +26,7 @@ buildNpmPackage {
   inherit pname version;
 
   inherit src;
-  npmDepsHash = "sha256-3fY0NCswRTnpDDsr1fDK9YZm8TUKCIMJ1+yw38dj0M8=";
+  npmDepsHash = "sha256-aLey8mxNYZCtI+E3W5T9ajOJfWZ04mvq1IWkXI9s52I=";
 
   npmFlags = [ "--legacy-peer-deps" ];
   makeCacheWritable = true;
@@ -60,7 +60,7 @@ buildNpmPackage {
         inherit version;
 
         src = "${src}/release/app";
-        npmDepsHash = "sha256-YkLT69QU7WMGRe95rfZ8TmnfIdWwtpWaqGY+wU48veQ=";
+        npmDepsHash = "sha256-l88NuPeURhzINxAazQ67XtRUv0C5VedBBuF8Zgy2HCY=";
 
         npmFlags = [ "--ignore-scripts" ];
         dontNpmBuild = true;
