From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.parrot-nvim: init at 2025-03-30
Date: Mon, 31 Mar 2025 14:55:23 +0000
Message-ID: <394928.rc2021213876@nixpkgs.nixlore.dev>
In-Reply-To: <394928.rc2021166274@nixpkgs.nixlore.dev>
References: <394928@nixpkgs.nixlore.dev> <394928.rc2021166274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394928#discussion_r2021213876
X-GitHub-Login: GaetanLepage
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

Missed it.
Spreading it has the advantage of reducing the diff when adding more entries. I don't have a strong preference for neither of them.
