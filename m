From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] vimPlugins: add luarocks plugins to `vim-plugin-names`
Date: Mon, 19 May 2025 12:20:20 +0000
Message-ID: <408700.patch.74dd081c160f@nixpkgs.nixlore.dev>
In-Reply-To: <408700@nixpkgs.nixlore.dev>
References: <408700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408700/commits/74dd081c160f18a22ffe781b1dc0107cbcb6909f
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied all urls from (minus the `/archive/...`):
```ShellSession
$ nix repl
> :l .
> lib.map (p: p.src.url) (lib.attrValues (callPackage ./pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix { inherit (neovimUtils) buildNeovimPlugin; } {} {}))
```
---
 .../editors/vim/plugins/vim-plugin-names      | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6f39a6589ad6..45d2f01dd87f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1444,6 +1444,35 @@ https://github.com/fruit-in/vim-nong-theme/,,
 https://github.com/jeffkreeftmeijer/vim-numbertoggle/,,
 https://github.com/tpope/vim-obsession/,,
 https://github.com/ocaml/vim-ocaml/,,
+https://github.com/j-hui/fidget.nvim/,,
+https://github.com/lewis6991/gitsigns.nvim/,,
+https://github.com/MagicDuck/grug-far.nvim/,,
+https://github.com/3rd/image.nvim/,,
+https://github.com/linrongbin16/lsp-progress.nvim/,,
+https://github.com/nvim-lualine/lualine.nvim/,,
+https://github.com/L3MON4D3/LuaSnip/,,
+https://github.com/rktjmp/lush.nvim/,,
+https://github.com/nvim-neorocks/lz.n/,,
+https://github.com/BirdeeHub/lze/,,
+https://github.com/BirdeeHub/lzextras/,,
+https://github.com/horriblename/lzn-auto-require/,,
+https://github.com/kikito/middleclass/,,
+https://github.com/echasnovski/mini.test/,,
+https://github.com/nvim-neorg/neorg/,,
+https://github.com/nvim-neotest/neotest/,,
+https://github.com/MunifTanjim/nui.nvim/,,
+https://github.com/hrsh7th/nvim-cmp/,,
+https://github.com/nvim-neotest/nvim-nio/,,
+https://github.com/nvim-tree/nvim-web-devicons/,,
+https://github.com/stevearc/oil.nvim/,,
+https://github.com/nvim-orgmode/orgmode/,,
+https://github.com/jghauser/papis.nvim/,,
+https://github.com/nvim-lua/plenary.nvim/,,
+https://github.com/rest-nvim/rest.nvim/,,
+https://github.com/nvim-neorocks/rocks-config.nvim/,,
+https://github.com/nvim-neorocks/rtp.nvim/,,
+https://github.com/mrcjkb/telescope-manix/,,
+https://github.com/nvim-telescope/telescope.nvim/,,
 https://github.com/rakr/vim-one/,,
 https://github.com/petRUShka/vim-opencl/,,
 https://github.com/sirtaj/vim-openscad/,HEAD,
