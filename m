From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.immunotation: cache external URLs
Date: Sun, 19 May 2024 23:33:29 +0000
Message-ID: <307071.rc1606124568@nixpkgs.nixlore.dev>
In-Reply-To: <307071.patch.d69d444fe1d1@nixpkgs.nixlore.dev>
References: <307071@nixpkgs.nixlore.dev> <307071.patch.d69d444fe1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307071#discussion_r1606124568
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1318,6 +1318,43 @@ let
> [...]
> +        url = "https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list";
> +        hash = "sha256-CRZ+0uHzcq5zK5eONucAChXIXO8tnq5sSEAS80Z7jhg=";
> +      };
> +
> +      MHCII40alleleList = fetchurl {
> +        url = "https://services.healthtech.dtu.dk/services/NetMHCIIpan-4.0/alleles_name.list";
> +        hash = "sha256-K4Ic2NUs3P4IkvOODwZ0c4Yh8caex5Ih0uO5jXRHp40=";
> +      };

Are these stable or should they be archived on the web archive?
