From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] fix imports
Date: Tue, 04 Feb 2025 03:27:32 +0000
Message-ID: <379249.patch.091dbe7d171c@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/091dbe7d171c38cbd51e429516db354fb68cdcc9
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 5ac5f95b6fa4..a35f788dba2e 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -2,15 +2,15 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchNpmDeps,
   cargo-tauri_1,
   glib-networking,
   nodejs,
-  npmHooks,
   openssl,
   pkg-config,
   webkitgtk_4_0,
   wrapGAppsHook4,
+  fetchFromGitHub,
+  pnpm_9
 }:
 
 rustPlatform.buildRustPackage rec {
