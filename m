From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] omp: 19.4.4 -> 19.4.6
Date: Fri, 11 Dec 2026 14:15:24 +0000
Message-ID: <600830.patch.4989d366c5fd@nixpkgs.nixlore.dev>
In-Reply-To: <600830@nixpkgs.nixlore.dev>
References: <600830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600830/commits/4989d366c5fdf019b5db77c0fedd97070eac264e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.4...v19.4.6

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.6

(cherry picked from commit 433a647b9e4c724bc12b1f06a1b661cf2cb0852b)
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 3430d21cf6b0..34edb968a986 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.4";
+  version = "19.4.6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RqE3qXaLBichPp1yF2Rdm7oO3CjMbHjS7W1250R9MFE=";
+    hash = "sha256-vFuXx9YAUCjb0QklY3GDoXxA42b5lEEogfNBTBigYxA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-VHVcBqNQ6kgh7S2TNNFEHR4brhUIOpy8DZpRw3Wtv/c=";
+    hash = "sha256-e40sNqJY7ZIObRaJThCE1Pu+XL1RHPW8tUWcKqlbQ3A=";
   };
 
   postPatch = ''
