From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:18:14 +0000
Message-ID: <405955.rc2094507171@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.34970867e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094507171
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -1,66 +1,97 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell update-shell.nix -i python
> +#!nix-shell update-shell.nix -i python3 -p "python3.withPackages(ps: with ps; [ requests])"

This doesn't work

```suggestion
#!nix-shell ./update-shell.nix -i python3
```
