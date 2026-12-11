From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] omp: 19.4.6 -> 19.4.8
Date: Fri, 11 Dec 2026 14:15:25 +0000
Message-ID: <600830.patch.12ebf74cfcc6@nixpkgs.nixlore.dev>
In-Reply-To: <600830@nixpkgs.nixlore.dev>
References: <600830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600830/commits/12ebf74cfcc6bd01cbd1a3c559cc000c34a98a89
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.6...v19.4.8

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.8

(cherry picked from commit 3e21a1de572cc4cb2d6b72a8b7ae92af472dd0eb)
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 34edb968a986..38028fae11e5 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.6";
+  version = "19.4.8";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vFuXx9YAUCjb0QklY3GDoXxA42b5lEEogfNBTBigYxA=";
+    hash = "sha256-hh4XprSO9s9y7TZNAssz6pE23bFa6bHqOZbDEnJCFQU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-e40sNqJY7ZIObRaJThCE1Pu+XL1RHPW8tUWcKqlbQ3A=";
+    hash = "sha256-g3aaz7SSjeSxr8fDiLL/Br4UPxmc+VTXflWgVFguA0w=";
   };
 
   postPatch = ''
