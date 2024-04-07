From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: init at 3.26
Date: Sun, 07 Apr 2024 08:28:12 +0000
Message-ID: <300794.rc1554846123@nixpkgs.nixlore.dev>
In-Reply-To: <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
References: <300794@nixpkgs.nixlore.dev> <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300794#discussion_r1554846123
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      url = "https://github.com/v2fly/domain-list-community/releases/download/20240331083526/dlc.dat";
> +      hash = "sha256-VERU038ETTDSH3cehI7n2VbMOyqZ9+BAQ022LXKI0y4=";
> +    };
> +    "geoip.db" = fetchurl {
> +      url = "https://github.com/SagerNet/sing-geoip/releases/download/20240312/geoip.db";
> +      hash = "sha256-d4eaQjntKKmDXn2x1/Vd0/lUCQRxQSXLOcw0JeYbf9Q=";
> +    };
> +    "geosite.db" = fetchurl {

I'd also recommend package this as well
