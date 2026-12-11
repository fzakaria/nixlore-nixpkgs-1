From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] omp: 19.4.1 -> 19.4.2
Date: Fri, 11 Dec 2026 14:15:22 +0000
Message-ID: <600830.patch.f8f1a0bcde45@nixpkgs.nixlore.dev>
In-Reply-To: <600830@nixpkgs.nixlore.dev>
References: <600830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600830/commits/f8f1a0bcde45d983e47c4676ea029e4a1b2f24c4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.1...v19.4.2

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.2

(cherry picked from commit 70beeebf5ca8a515bce9e55f1b69586a2ad2e1d5)
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 29f27526cffb..49b51b58a6e8 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.1";
+  version = "19.4.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qHSJ/E+g46RNafmNv9QDN5SNwlPurzaixMNGwdXHu6o=";
+    hash = "sha256-Q3+qqkPIFocl3t+lATfQNow+a2taqCfbS94/mvfJq/0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-xG3VKhdFoCMwLifueQyV90XKnF9VOcTzsNtU4VlHxhc=";
+    hash = "sha256-C8yECMhRdonJFBnLSWYYTYdMzwqHILfCiu9al9u1IbU=";
   };
 
   postPatch = ''
