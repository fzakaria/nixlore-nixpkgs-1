From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-bacon: init at 2024-02-12
Date: Wed, 14 Feb 2024 10:19:27 +0000
Message-ID: <288660.rc1489234145@nixpkgs.nixlore.dev>
In-Reply-To: <288660.rc1489182339@nixpkgs.nixlore.dev>
References: <288660@nixpkgs.nixlore.dev> <288660.rc1489182339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288660#discussion_r1489234145
X-GitHub-Login: teto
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

vim plugins typically dont make releases but the naming is interesting for `buildNeovimPlugin` since we could see from what version of the lua package it was generated. @GaetanLepage it should be easy to tweak the version in `buildNeovimPlugin`, are you interested in doing this ? might be another PR though
