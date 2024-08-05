From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] vencord: sort inputs
Date: Mon, 05 Aug 2024 08:22:10 +0000
Message-ID: <332423.patch.a76791c8b30c@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423/commits/a76791c8b30cea5f0879c27bea4f0d51294005ef
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ve/vencord/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 653a2d40491c..3301880f6a93 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -1,12 +1,12 @@
 {
-  stdenv,
+  esbuild,
   fetchFromGitHub,
-  lib,
   git,
+  lib,
+  nix-update-script,
   nodejs,
   pnpm,
-  esbuild,
-  nix-update-script,
+  stdenv,
   buildWebExtension ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
