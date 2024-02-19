From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.none-ls-nvim: add plenary-nvim dependency
Date: Mon, 19 Feb 2024 17:53:07 +0000
Message-ID: <289919.rc1494891319@nixpkgs.nixlore.dev>
In-Reply-To: <289919.patch.63a86e3ab3f4@nixpkgs.nixlore.dev>
References: <289919@nixpkgs.nixlore.dev> <289919.patch.63a86e3ab3f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289919#discussion_r1494891319
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -955,6 +955,10 @@
>      dependencies = with self; [ nui-nvim ];
>    };
>  
> +  none-ls-nvim = super.none-ls-nvim.overrideAttrs {
> +    dependencies = with self; [ plenary-nvim ];

when there is only one dependency, I prefer `self.plenary-nvim` which is shorter.
