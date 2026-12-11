From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] omp: 19.4.8 -> 19.4.9
Date: Fri, 11 Dec 2026 14:15:26 +0000
Message-ID: <600830.patch.9877ead8f2d4@nixpkgs.nixlore.dev>
In-Reply-To: <600830@nixpkgs.nixlore.dev>
References: <600830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600830/commits/9877ead8f2d4fde558ffe23e40a6756c9e018580
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.8...v19.4.9

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.9

(cherry picked from commit 7948d4b2f1d79fdfc9ef0c79d0dd28180c3a53b7)
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 38028fae11e5..0914910afecb 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.8";
+  version = "19.4.9";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hh4XprSO9s9y7TZNAssz6pE23bFa6bHqOZbDEnJCFQU=";
+    hash = "sha256-zJj/R+18UlEyg1BL8lw6mJgPfhJKfV9oLgw5KHss2ok=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-g3aaz7SSjeSxr8fDiLL/Br4UPxmc+VTXflWgVFguA0w=";
+    hash = "sha256-QPPXijrCVURQjUqXZBUVf6C/N+urgpjkhoU/pd89zHI=";
   };
 
   postPatch = ''
