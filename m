From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 17:19:17 +0000
Message-ID: <377743.rc1934290592@nixpkgs.nixlore.dev>
In-Reply-To: <377743.patch.80a2be42dfc8@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev> <377743.patch.80a2be42dfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#discussion_r1934290592
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -125,6 +126,27 @@ let
> [...]
> +      lazy-nvim
> +      nvim-cmp
> +      nvim-lspconfig
> +      nvim-treesitter
> +      plenary-nvim
> +      vim-airline
> +      vim-fugitive
> +      vim-surround

I think I would add all the plugins manager because breaking those could be a huge pain for users:
paq / plug / mini.something (never used any mini plugin) / the new packer ? (https://github.com/lewis6991/pckr.nvim)
