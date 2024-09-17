From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] vencord: sort inputs
Date: Tue, 17 Sep 2024 11:26:37 +0000
Message-ID: <342513.patch.07120dcc53d3@nixpkgs.nixlore.dev>
In-Reply-To: <342513@nixpkgs.nixlore.dev>
References: <342513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342513/commits/07120dcc53d3c1e865aed26648af0fd24d2b133c
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit a76791c8b30cea5f0879c27bea4f0d51294005ef)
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
