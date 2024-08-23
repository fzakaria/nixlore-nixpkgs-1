From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-d2: unstable-2023-03-30 -> 0.3.0
Date: Fri, 23 Aug 2024 21:33:09 +0000
Message-ID: <333011.rc1729536750@nixpkgs.nixlore.dev>
In-Reply-To: <333011.rc1726954552@nixpkgs.nixlore.dev>
References: <333011@nixpkgs.nixlore.dev> <333011.rc1726954552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333011#discussion_r1729536750
X-GitHub-Login: SuperSandro2000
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

If you can remember in the future why the test was disabled.

We usually don't really hold back version updates because they didn't change enough. Quick and simple PR.
