From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cinnamon-nvim: init at 2024-04-26
Date: Fri, 31 May 2024 13:01:36 +0000
Message-ID: <316141.rc1622387943@nixpkgs.nixlore.dev>
In-Reply-To: <316141.patch.d0e62a8352eb@nixpkgs.nixlore.dev>
References: <316141@nixpkgs.nixlore.dev> <316141.patch.d0e62a8352eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316141#discussion_r1622387943
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17370,5 +17370,17 @@ final: prev:
>      meta.homepage = "https://github.com/jhradilek/vim-snippets/";
>    };
>  
> +  cinnamon-nvim = buildVimPlugin {
> +    pname = "cinnamon.nvim";

```suggestion
    pname = "cinnamon-nvim";
```
