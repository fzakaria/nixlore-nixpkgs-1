From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.cord-nvim: 0-unstable-2024-09-26 -> 0-unstable-2024-12-17
Date: Fri, 20 Dec 2024 05:03:38 +0000
Message-ID: <366715.patch.3f573a1b5d82@nixpkgs.nixlore.dev>
In-Reply-To: <366715@nixpkgs.nixlore.dev>
References: <366715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366715/commits/3f573a1b5d82f6947ed0f6572de9eee3a9688df6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cord-nvim/default.nix             | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix
index 1346697f0c09..43c0eeb5d9a8 100644
--- a/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/cord-nvim/default.nix
@@ -7,19 +7,19 @@
   vimUtils,
 }:
 let
-  version = "0-unstable-2024-09-26";
+  version = "0-unstable-2024-12-17";
   src = fetchFromGitHub {
     owner = "vyfor";
     repo = "cord.nvim";
-    rev = "a26b00d58c42174aadf975917b49cec67650545f";
-    hash = "sha256-jUxBvWnj0+axuw2SZ2zLzlhZS0tu+Bk8+wHtXENofkw=";
+    rev = "c82ab475e7bb198d6fac20833a3468de1a1d14d0";
+    hash = "sha256-GVy8q9Fxb3mzx6mUQyIMumjnwZ7W08dPz1O3ckzVvdE=";
   };
   extension = if stdenv.hostPlatform.isDarwin then "dylib" else "so";
   cord-nvim-rust = rustPlatform.buildRustPackage {
     pname = "cord.nvim-rust";
     inherit version src;
 
-    cargoHash = "sha256-M5mTdBACTaUVZhPpMOf1KQ3BcQpEoD2isAKRn+iAWjc=";
+    cargoHash = "sha256-unE600Uo8fXaFV0UWRhBenhQaXftDH7K+HyQ/9xo7JY=";
 
     installPhase =
       let
