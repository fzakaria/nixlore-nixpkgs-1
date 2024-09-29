From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.alpha-nvim: remove nvim-web-devicons dependency
Date: Sun, 29 Sep 2024 15:15:37 +0000
Message-ID: <345310.patch.3fe004b9ff85@nixpkgs.nixlore.dev>
In-Reply-To: <345310@nixpkgs.nixlore.dev>
References: <345310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345310/commits/3fe004b9ff859feaba2a55c09d53d50b5fe9bc9e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listed as optional dependency, along with mini.icons
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index c5ae4fa1b470..80b27d9db177 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -139,9 +139,6 @@ let
 in
 {
   alpha-nvim = super.alpha-nvim.overrideAttrs {
-    dependencies = [
-      self.nvim-web-devicons # required by the startify theme
-    ];
     nvimRequireCheck = "alpha";
   };
 
