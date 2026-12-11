From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] vimPlugins.nvim-biscuits: nvim-treesitter-legacy -> nvim-treesitter
Date: Fri, 11 Dec 2026 17:36:32 +0000
Message-ID: <600928.patch.7b9290f65bc2@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/7b9290f65bc2b916503066236d9e692328826e15
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/code-biscuits/nvim-biscuits/commit/d93dcdee3a3dfd5101785447658e744f153957db
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 6efee5554d79..087501365f4b 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3274,7 +3274,7 @@ assertNoAdditions {
 
   nvim-biscuits = super.nvim-biscuits.overrideAttrs {
     dependencies = with self; [
-      nvim-treesitter-legacy
+      nvim-treesitter
       plenary-nvim
     ];
   };
