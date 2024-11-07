From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.snacks-nvim: init at 2024-11-07
Date: Thu, 07 Nov 2024 17:17:48 +0000
Message-ID: <354276.rc1833082811@nixpkgs.nixlore.dev>
In-Reply-To: <354276.patch.92f2da53a73c@nixpkgs.nixlore.dev>
References: <354276@nixpkgs.nixlore.dev> <354276.patch.92f2da53a73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354276#discussion_r1833082811
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -935,6 +935,7 @@ https://github.com/m4xshen/smartcolumn.nvim/,,
>  https://github.com/gorkunov/smartpairs.vim/,,
>  https://github.com/ibhagwan/smartyank.nvim/,,
>  https://github.com/camspiers/snap/,,
> +https://github.com/folke/snacks.nvim,HEAD,

quibble: (not sure if relevant, but this is consistent with the others)

```suggestion
https://github.com/folke/snacks.nvim/,HEAD,
```
