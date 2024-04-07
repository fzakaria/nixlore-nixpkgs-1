From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: init at 3.26
Date: Sun, 07 Apr 2024 08:26:13 +0000
Message-ID: <300794.rc1554845748@nixpkgs.nixlore.dev>
In-Reply-To: <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
References: <300794@nixpkgs.nixlore.dev> <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300794#discussion_r1554845748
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      name = "libneko";
> +      rev = "5277a5bfc889ee7a89462695b0e678c1bd4909b1";
> +      hash = "sha256-6dlWDzI9ox4PQzEtJNgwA0pXmPC7fGrGId88Zl+1gpw=";
> +    };
> +  };
> +
> +  geodata = {
> +    "geoip.dat" = fetchurl {

This is packaged as https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/data/misc/v2ray-geoip/default.nix
