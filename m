From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Sun, 15 Sep 2024 13:14:25 +0000
Message-ID: <332758.rc1760045359@nixpkgs.nixlore.dev>
In-Reply-To: <332758.rc1758171516@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev> <332758.rc1758171516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#discussion_r1760045359
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -911,6 +911,15 @@
>      passthru.python3Dependencies = ps: [ ps.jupytext ];
>    };
>  
> +  kulala-nvim = super.kulala-nvim.overrideAttrs {
> +    dependencies = with self; [ (nvim-treesitter.withPlugins (p: [ p.http ])) ];

@teto might know better
