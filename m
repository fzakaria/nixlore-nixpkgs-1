From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] paseo: 0.18.1 -> 0.18.2
Date: Fri, 11 Dec 2026 14:24:43 +0000
Message-ID: <600835.patch.cbb110ae73eb@nixpkgs.nixlore.dev>
In-Reply-To: <600835@nixpkgs.nixlore.dev>
References: <600835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600835/commits/cbb110ae73ebcf9bd3c96552dba510d5fcd78a7e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.18.1...v0.18.2

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.18.2/CHANGELOG.md

(cherry picked from commit d230f4fd8b10dfd52af655515051cc5b866ae5af)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 1caae9bfe319..451f2e8e094a 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.18.1";
+  version = "0.18.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WUJIjIvTIKFgA42ypVdnw4c0p/tQTDVb7m6nIGAX0uk=";
+    hash = "sha256-hVS7jexuSbCUu14S4gOoHvelY4o5HTcKkiaP01SVemY=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-ZRO7jRu+2l/SDht7GQT6z+PokN0sIF9v1bGr3/0RKOY=";
+  npmDepsHash = "sha256-ePhqN/J3PZQf2wWNt3rvbf2TzGUhr1i0GHY+eGX03A4=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
