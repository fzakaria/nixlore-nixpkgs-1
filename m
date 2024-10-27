From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.magma-nvim-goose: deprecate in favor of magma-nvim
Date: Sun, 27 Oct 2024 20:03:36 +0000
Message-ID: <351709.rc1818171702@nixpkgs.nixlore.dev>
In-Reply-To: <351709@nixpkgs.nixlore.dev>
References: <351709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351709#discussion_r1818171702
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -86,6 +86,7 @@ mapAliases (with prev; {
>    indent-blankline-nvim-lua = indent-blankline-nvim; # backwards compat, added 2021-07-05
>    ipython             = vim-ipython;
>    latex-live-preview  = vim-latex-live-preview;
> +  magma-nvim-goose    = magma-nvim; # fork has been archived in favor of the original project

suggestion: add a deprecation warning.
