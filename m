From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] vimPlugins.iswap-nvim: remove nvim-treesitter-legacy dependency
Date: Fri, 11 Dec 2026 17:36:28 +0000
Message-ID: <600928.patch.72d03115d21d@nixpkgs.nixlore.dev>
In-Reply-To: <600928@nixpkgs.nixlore.dev>
References: <600928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600928/commits/72d03115d21d0fec38c0e0f3fffaf36f90b1e247
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mizlan/iswap.nvim/commit/04a14a61319f03b15e851da4dc9b839196872106
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index cfd6a1d7195e..556fa8748105 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1968,10 +1968,6 @@ assertNoAdditions {
     };
   });
 
-  iswap-nvim = super.iswap-nvim.overrideAttrs {
-    dependencies = [ self.nvim-treesitter-legacy ];
-  };
-
   jdaddy-vim = super.jdaddy-vim.overrideAttrs (old: {
     meta = old.meta // {
       license = lib.licenses.vim;
