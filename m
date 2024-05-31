From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.faster-nvim: init at 2024-04-11
Date: Fri, 31 May 2024 13:01:07 +0000
Message-ID: <316134.rc1622387411@nixpkgs.nixlore.dev>
In-Reply-To: <316134.patch.39059792ab0a@nixpkgs.nixlore.dev>
References: <316134@nixpkgs.nixlore.dev> <316134.patch.39059792ab0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316134#discussion_r1622387411
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17370,5 +17370,17 @@ final: prev:
>      meta.homepage = "https://github.com/jhradilek/vim-snippets/";
>    };
>  
> +  faster-nvim = buildVimPlugin {
> +    pname = "faster.nvim";

```suggestion
    pname = "faster-nvim";
```
