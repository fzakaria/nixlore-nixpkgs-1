From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cord-nvim: 0-unstable-2024-12-17 -> 2.3.2-unstable-2024-12-22
Date: Tue, 31 Dec 2024 01:25:51 +0000
Message-ID: <369544.patch.15f7cc28f994@nixpkgs.nixlore.dev>
In-Reply-To: <369544@nixpkgs.nixlore.dev>
References: <369544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369544/commits/15f7cc28f994733779eb90cdb156ba216e77d4b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/cord-nvim/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index 43c0eeb5d9a8..2c90897c21fc 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -7,19 +7,19 @@
   vimUtils,
 }:
 let
-  version = "0-unstable-2024-12-17";
+  version = "2.3.2-unstable-2024-12-22";
   src = fetchFromGitHub {
     owner = "vyfor";
     repo = "cord.nvim";
-    rev = "c82ab475e7bb198d6fac20833a3468de1a1d14d0";
-    hash = "sha256-GVy8q9Fxb3mzx6mUQyIMumjnwZ7W08dPz1O3ckzVvdE=";
+    rev = "8ead1d237ddfc157b593262f29804b169fdf238c";
+    hash = "sha256-zdRNFT2fqEHYiARR0qX8F6P5kTuiz5GOGDsLH/yVrlo=";
   };
   extension = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
   cord-nvim-rust = rustPlatform.buildRustPackage {
     pname = "cord.nvim-rust";
     inherit version src;
 
-    cargoHash = "sha256-unE600Uo8fXaFV0UWRhBenhQaXftDH7K+HyQ/9xo7JY=";
+    cargoHash = "sha256-Gky5vmdxMCcOy6ER86rU+66gf9DsWuZixHs0lKxD3XQ=";
 
     installPhase =
       let
