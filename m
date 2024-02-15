From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-bacon: init at 2024-02-12
Date: Thu, 15 Feb 2024 10:33:57 +0000
Message-ID: <288660.rc1490786841@nixpkgs.nixlore.dev>
In-Reply-To: <288660.rc1489182339@nixpkgs.nixlore.dev>
References: <288660@nixpkgs.nixlore.dev> <288660.rc1489182339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288660#discussion_r1490786841
X-GitHub-Login: GaetanLepage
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

Addressed in #289008
