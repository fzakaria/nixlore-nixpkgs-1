From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 17:23:13 +0000
Message-ID: <377743.rc1934296335@nixpkgs.nixlore.dev>
In-Reply-To: <377743.rc1934290592@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev> <377743.rc1934290592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#discussion_r1934296335
X-GitHub-Login: khaneliman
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

Agree, makes sense. 

- packer-nvim
- mini-deps
- pckr (not packaged yet?)
- lazy-nvim
