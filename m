From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Thu, 10 Oct 2024 19:49:06 +0000
Message-ID: <336137.rc1796000842@nixpkgs.nixlore.dev>
In-Reply-To: <336137.patch.ecee72e2475c@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.patch.ecee72e2475c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1796000842
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -251,10 +251,15 @@ nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --github-token=mytoken
>  Alternatively, set the number of processes to a lower count to avoid rate-limiting.
>  
>  ```sh
> -
>  nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater --proc 1'
>  ```
>  
> +If you want to update only certain plugins, you can specify their names to `update` flag. Note that those name must be the same as in `pkgs/applications/editors/vim/plugins/vim-plugin-names` file.

```suggestion
If you want to update only certain plugins, you can specify them after the `update` command. Note that you must use the same plugin names as the `pkgs/applications/editors/vim/plugins/vim-plugin-names` file.
```
