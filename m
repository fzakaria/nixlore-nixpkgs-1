From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.render-markdown-nvim: add nvim-treesitter dependency
Date: Mon, 23 Sep 2024 08:22:43 +0000
Message-ID: <343557.rc1770962092@nixpkgs.nixlore.dev>
In-Reply-To: <343557.patch.0ed2854362b7@nixpkgs.nixlore.dev>
References: <343557@nixpkgs.nixlore.dev> <343557.patch.0ed2854362b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343557#discussion_r1770962092
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1498,6 +1498,10 @@
>      dependencies = with self; [ nvim-treesitter plenary-nvim ];
>    };
>  
> +  render-markdown-nvim = super.render-markdown-nvim.overrideAttrs {
> +    dependencies = with self; [ nvim-treesitter ];

`nvimRequireCheck = "render-markdown"`?
