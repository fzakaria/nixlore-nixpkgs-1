From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.parrot-nvim: init at 2025-03-30
Date: Mon, 31 Mar 2025 14:28:37 +0000
Message-ID: <394928.rc2021166274@nixpkgs.nixlore.dev>
In-Reply-To: <394928.patch.5664f19152f6@nixpkgs.nixlore.dev>
References: <394928@nixpkgs.nixlore.dev> <394928.patch.5664f19152f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394928#discussion_r2021166274
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2674,6 +2674,21 @@ in
>      ];
>    };
>  
> +  parrot-nvim = super.parrot-nvim.overrideAttrs {
> +    runtimeDeps = [
> +      curl
> +    ];

Just a style suggestion
```suggestion
    runtimeDeps = [ curl ];
```
