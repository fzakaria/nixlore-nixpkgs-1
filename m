From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Wed, 04 Sep 2024 18:28:40 +0000
Message-ID: <337961.rc1744246117@nixpkgs.nixlore.dev>
In-Reply-To: <337961.patch.6be2026b6d14@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev> <337961.patch.6be2026b6d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#discussion_r1744246117
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -184,6 +184,25 @@ with pkgs;
> [...]
> +        autoconf
> +        automake
> +      ];
> +      substitutions = {
> +        inherit gnulib;
> +      };
> +    } ../build-support/setup-hooks/gnulib-bootstrap.sh
> +  ) { };

I _think_ this can be in `pkgs/by-name/gn/gnulibBootstrapHook`. I'd prefer that.
