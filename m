From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-d2: unstable-2023-03-30 -> 0.3.0
Date: Fri, 23 Aug 2024 20:46:14 +0000
Message-ID: <333011.rc1729499108@nixpkgs.nixlore.dev>
In-Reply-To: <333011.rc1726954552@nixpkgs.nixlore.dev>
References: <333011@nixpkgs.nixlore.dev> <333011.rc1726954552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333011#discussion_r1729499108
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-d2/package.nix b/pkgs/by-name/md/mdbook-d2/package.nix
> @@ -7,16 +7,17 @@
> [...]
> -    hash = "sha256-cmmOmJHARIBCQQEsffnBh4nc2XEDPBzLPcCrOwfTKS8=";
> +    rev = "v${version}";
> +    hash = "sha256-IkMydlmUQrZbOZYzQFxzROhdwlcO0H6MzQo42fBEYQE=";
>    };
>  
> -  cargoHash = "sha256-ACwEWK5upeRLo7HU+1kKunecnEeZm0ufUaQjJkXM/4I=";
> +  cargoHash = "sha256-xc00/FOQtAg2u8bZxaTbk8+gX7r+q9O8DKgWchPnOJc=";
> +  doCheck = false;

Hi
should i add it now or i can wait until i want to make a pull request for a newer version?
actually there is a newer 0.3.1 version but it's not different enough to make a pull pull request for now
