From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Sun, 10 Nov 2024 15:54:43 +0000
Message-ID: <336137.rc1835728051@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1835700824@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1835700824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1835728051
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -264,10 +264,15 @@ nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken
> [...]
> -
>  nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --proc 1'
>  ```
>  
> +If you want to update only certain plugins, you can specify them after the `update` command. Note that you must use the same plugin names as the `pkgs/applications/editors/vim/plugins/vim-plugin-names` file.
> +
> +```sh
> +nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater update "nvim-treesitter" "LazyVim"'

No, but it is easier to read if they are there. I can remove it if you want
