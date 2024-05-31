From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.git-prompt-string-lualine-nvim: init at 2024-04-22
Date: Fri, 31 May 2024 13:00:27 +0000
Message-ID: <316142.rc1622386708@nixpkgs.nixlore.dev>
In-Reply-To: <316142.patch.cd7e46a408a3@nixpkgs.nixlore.dev>
References: <316142@nixpkgs.nixlore.dev> <316142.patch.cd7e46a408a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316142#discussion_r1622386708
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17370,5 +17370,17 @@ final: prev:
>      meta.homepage = "https://github.com/jhradilek/vim-snippets/";
>    };
>  
> +  git-prompt-string-lualine-nvim = buildVimPlugin {
> +    pname = "git-prompt-string-lualine.nvim";

```suggestion
    pname = "git-prompt-string-lualine-nvim";
```
