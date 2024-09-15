From: "aarnphm" <aarnphm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 13:38:28 +0000
Message-ID: <339921.rc1760050056@nixpkgs.nixlore.dev>
In-Reply-To: <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760050056
X-GitHub-Login: aarnphm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -154,6 +154,14 @@
>      dependencies = with super; [ plenary-nvim ];
>    };
>  
> +  avante-nvim = (callPackage ./avante-nvim { }).overrideAttrs {
> +    dependencies = with self; [
> +      dressing-nvim

can you also add nvim-treesitter?

we will merge https://github.com/yetone/avante.nvim/pull/496 soon which requires treesitter.
