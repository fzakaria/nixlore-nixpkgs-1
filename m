From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.none-ls-nvim: add plenary-nvim dependency
Date: Mon, 19 Feb 2024 23:09:45 +0000
Message-ID: <289919.rc1495078231@nixpkgs.nixlore.dev>
In-Reply-To: <289919.rc1494891319@nixpkgs.nixlore.dev>
References: <289919@nixpkgs.nixlore.dev> <289919.rc1494891319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289919#discussion_r1495078231
X-GitHub-Login: GaetanLepage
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

Done !
