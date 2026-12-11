From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] paseo: 0.18.2 -> 0.20.0
Date: Fri, 11 Dec 2026 14:24:45 +0000
Message-ID: <600835.patch.c111930e518c@nixpkgs.nixlore.dev>
In-Reply-To: <600835@nixpkgs.nixlore.dev>
References: <600835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600835/commits/c111930e518c431554ed3a7818645c44ee403da5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.18.2...v0.20.0

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.20.0/CHANGELOG.md

(cherry picked from commit 154a738b9aa722b7ed300db0f4deb77f3246edc5)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 451f2e8e094a..cba2fb613b8f 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.18.2";
+  version = "0.20.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hVS7jexuSbCUu14S4gOoHvelY4o5HTcKkiaP01SVemY=";
+    hash = "sha256-RwDGdPoYWd21BT695tMetTdcFWNi1UURVsQzaNvMu2Q=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-ePhqN/J3PZQf2wWNt3rvbf2TzGUhr1i0GHY+eGX03A4=";
+  npmDepsHash = "sha256-hVNAZdg8CiACah7oMiP5OKad+7WF3jG5TWoy3gkmDSI=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
