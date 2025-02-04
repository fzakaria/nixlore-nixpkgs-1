From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] Change version
Date: Tue, 04 Feb 2025 03:27:34 +0000
Message-ID: <379249.patch.643339c6a98a@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/643339c6a98a8e7ecfc34638983cbe755ed43ee5
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index a25c4bafa8bd..2a11879e5d6a 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -10,7 +10,7 @@
   webkitgtk_4_0,
   wrapGAppsHook4,
   fetchFromGitHub,
-  pnpm_9
+  pnpm_9,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -44,6 +44,7 @@ rustPlatform.buildRustPackage rec {
 
       pkg-config
       wrapGAppsHook4
+      vite
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       rustPlatform.bindgenHook
@@ -54,6 +55,8 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking
       webkitgtk_4_0
+      nodejs
+      pnpm_9
     ];
 
   meta = {
