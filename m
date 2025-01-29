From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 14:05:54 +0000
Message-ID: <377743.rc1933944217@nixpkgs.nixlore.dev>
In-Reply-To: <377743.patch.80a2be42dfc8@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev> <377743.patch.80a2be42dfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#discussion_r1933944217
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -125,6 +126,26 @@ let
> [...]
> +      nvim-treesitter
> +      vim-airline
> +      vim-fugitive
> +      vim-surround
> +    ];
> +
> +    meta = {
> +      description = "Collection of popular vim plugins (for internal testing purposes)";

Given this description.
