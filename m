From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 17:37:13 +0000
Message-ID: <414273.rc2129521895@nixpkgs.nixlore.dev>
In-Reply-To: <414273.rc2129395352@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.rc2129395352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2129521895
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +  pariVersion = "pari-2.15.4";
> +  gmpVersion = "gmp-6.3.0";
> +
> +  pariSrc = fetchurl {
> +    url = "https://pari.math.u-bordeaux.fr/pub/pari/OLD/2.15/${pariVersion}.tar.gz";

Done [here](https://github.com/NixOS/nixpkgs/pull/411812), I will rebase this branch.
