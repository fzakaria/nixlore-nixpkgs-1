From: "Reinis Taukulis" <reinis.taukulis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.avante-nvim: 2024-09-30 -> 2024-10-18
Date: Sun, 20 Oct 2024 18:39:38 +0000
Message-ID: <350080.patch.7e32c422e600@nixpkgs.nixlore.dev>
In-Reply-To: <350080@nixpkgs.nixlore.dev>
References: <350080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350080/commits/7e32c422e600b1f03bb9bad3f9d76872a35341eb
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/avante-nvim/default.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
index 936d12af0434..d31ce3e661c8 100644
--- a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
@@ -10,13 +10,13 @@
 }:
 
 let
-  version = "2024-09-30";
+  version = "2024-10-18";
 
   src = fetchFromGitHub {
     owner = "yetone";
     repo = "avante.nvim";
-    rev = "0705234991d03170a72582085dc508600a03a779";
-    hash = "sha256-tAigYqS3ZAtZJp7RaarbXrDxrjiYu2wjNHq6GP/BMfk=";
+    rev = "36b23cef16c2c624c34bea213f01c06782d2ca40";
+    hash = "sha256-QUFcJMbfr5BAS04ig1IHLCMLACeQhFVH9ZCH/VD8i8Y=";
   };
 
   meta = with lib; {
@@ -71,6 +71,5 @@ vimUtils.buildVimPlugin {
     '';
 
   doInstallCheck = true;
-  # TODO: enable after https://github.com/NixOS/nixpkgs/pull/342240 merged
-  # nvimRequireCheck = "avante";
+  nvimRequireCheck = "avante";
 }
