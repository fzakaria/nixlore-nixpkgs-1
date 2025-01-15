From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added new vimPlugin named 'typr'
Date: Wed, 15 Jan 2025 11:45:30 +0000
Message-ID: <374028.rc1916419773@nixpkgs.nixlore.dev>
In-Reply-To: <374028.patch.46043d3d7fc8@nixpkgs.nixlore.dev>
References: <374028@nixpkgs.nixlore.dev> <374028.patch.46043d3d7fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374028#discussion_r1916419773
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1606,3 +1606,4 @@ https://github.com/zk-org/zk-nvim/,HEAD,
>  https://github.com/troydm/zoomwintab.vim/,,
>  https://github.com/jalvesaq/zotcite/,HEAD,
>  https://github.com/nanotee/zoxide.vim/,,
> +https://github.com/nvzone/typr/,master,typr

Please use the script to add the plugins

```
nix-build -A vimPluginsUpdater && ./result/bin/vim-plugins-updater add 'nvzone/typr'
```
