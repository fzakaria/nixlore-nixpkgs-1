From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] omp: 19.4.2 -> 19.4.4
Date: Fri, 11 Dec 2026 14:15:23 +0000
Message-ID: <600830.patch.bd0dceb8553a@nixpkgs.nixlore.dev>
In-Reply-To: <600830@nixpkgs.nixlore.dev>
References: <600830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600830/commits/bd0dceb8553af6571c8efabab5ab79df79978acc
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.2...v19.4.4

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.4

(cherry picked from commit 4a5c85a322d4f1d0b34dceb60eb8814bcfedc661)
---
 pkgs/by-name/om/omp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 49b51b58a6e8..3430d21cf6b0 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.2";
+  version = "19.4.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q3+qqkPIFocl3t+lATfQNow+a2taqCfbS94/mvfJq/0=";
+    hash = "sha256-RqE3qXaLBichPp1yF2Rdm7oO3CjMbHjS7W1250R9MFE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-C8yECMhRdonJFBnLSWYYTYdMzwqHILfCiu9al9u1IbU=";
+    hash = "sha256-VHVcBqNQ6kgh7S2TNNFEHR4brhUIOpy8DZpRw3Wtv/c=";
   };
 
   postPatch = ''
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-gRWIgz0saD5o4QxmbxGytNmQUz0IhBi8rcMTjjB0xIk=";
+    outputHash = "sha256-5UbgYhHncS16QrGnWEW8/9LL5sQsy7W+tMQD/HEvdoo=";
     outputHashMode = "recursive";
   };
 
