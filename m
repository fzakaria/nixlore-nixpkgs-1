From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Thu, 22 Aug 2024 12:05:48 +0000
Message-ID: <336137.rc1726929602@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1724850993@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1724850993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1726929602
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -251,10 +251,15 @@ nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken
> [...]
> -
>  nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --proc 1'
>  ```
>  
> +If you want to update only certain plugins, you can specify their names to `--update` flag. Note that those name must be the same as in `pkgs/applications/editors/vim/plugins/vim-plugin-names` file.
> +
> +```sh
> +nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --update "nvim-treesitter" "LazyVim"'

Fixed [here](https://github.com/NixOS/nixpkgs/compare/0c322416d8569700c1a24589e060a04243eb581c..b306fc0cf6fc572163b1da98834def72621c9432), thanks!
