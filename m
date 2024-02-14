From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-bacon: init at 2024-02-12
Date: Wed, 14 Feb 2024 09:40:15 +0000
Message-ID: <288660.rc1489182339@nixpkgs.nixlore.dev>
In-Reply-To: <288660.patch.fa1cc6fbfdab@nixpkgs.nixlore.dev>
References: <288660@nixpkgs.nixlore.dev> <288660.patch.fa1cc6fbfdab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288660#discussion_r1489182339
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -16479,5 +16479,17 @@ final: prev:
>      meta.homepage = "https://github.com/jhradilek/vim-snippets/";
>    };
>  
> +  nvim-bacon = buildVimPlugin {
> +    pname = "nvim-bacon";
> +    version = "2024-02-12";

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming about versioning

```suggestion
    version = "0-unstable-2024-02-12";
```
