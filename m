From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] paseo: 0.20.2 -> 0.20.3
Date: Fri, 11 Dec 2026 14:24:47 +0000
Message-ID: <600835.patch.010f66a5b2d5@nixpkgs.nixlore.dev>
In-Reply-To: <600835@nixpkgs.nixlore.dev>
References: <600835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600835/commits/010f66a5b2d56c17282c32b9fb0a71ab920d6450
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.20.2...v0.20.3

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.20.3/CHANGELOG.md

(cherry picked from commit 6383b7a24854079fcfd406ac3c1f08a4c4e52459)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index c3ae368e33ff..2d3d304089f9 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.20.2";
+  version = "0.20.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7p+rjdaYCbFaKX9zjX0v2bADI3A0bHiCFmqcgbcUuwo=";
+    hash = "sha256-4DkUx2/CtXIFj1meyvE6OOHlTHArQSOBmSFc9LkL4Lo=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-ZZEQ9x2dNnLB6rxI6Depx+kGYjVYNgzxnTUzb9R1Q7w=";
+  npmDepsHash = "sha256-VYcDowURgEphAw+/eUW5dZvo+rWb8oR+cCdSLa4dPgQ=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
