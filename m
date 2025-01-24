From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.sg-nvim: 1.1.0-unstable-2024-12-15 -> 1.1.0-unstable-2025-01-21
Date: Fri, 24 Jan 2025 08:20:50 +0000
Message-ID: <376333.patch.d549d70c7865@nixpkgs.nixlore.dev>
In-Reply-To: <376333@nixpkgs.nixlore.dev>
References: <376333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376333/commits/d549d70c786529f4dcb585331d15de9211406900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/sg-nvim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
index 05922d1adaad..7a2f1101decc 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sg-nvim/default.nix
@@ -9,19 +9,19 @@
   vimUtils,
 }:
 let
-  version = "1.1.0-unstable-2024-12-15";
+  version = "1.1.0-unstable-2025-01-21";
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "sg.nvim";
-    rev = "7c423ebeb028b3534eb20fe54972825384dbe7d6";
-    hash = "sha256-ALAYX/1MTk0fCA8THunoHz8QTlWkg+pgiSp2n3B4KrU=";
+    rev = "775f22b75a9826eabf69b0094dd1d51d619fe552";
+    hash = "sha256-i5g+pzxB8pAORLbr1wlYWUTsrJJmVj9UwlCg8pU3Suw=";
   };
 
   sg-nvim-rust = rustPlatform.buildRustPackage {
     pname = "sg-nvim-rust";
     inherit version src;
 
-    cargoHash = "sha256-t0+0Zw8NjCD1VB1hTrSjOa1130IVanoTALdFoTloFe4=";
+    cargoHash = "sha256-4GaBrIMPuPOPeMVlDlb9XBe2txeM4196sdZ1r8bu7Kk=";
 
     nativeBuildInputs = [ pkg-config ];
 
