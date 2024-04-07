From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nekoray: init at 3.26
Date: Sun, 07 Apr 2024 08:27:48 +0000
Message-ID: <300794.rc1554846034@nixpkgs.nixlore.dev>
In-Reply-To: <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
References: <300794@nixpkgs.nixlore.dev> <300794.patch.68574b9c1141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300794#discussion_r1554846034
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/202404012210/geoip.dat";
> +      hash = "sha256-0SOSwfSzee7UxJaa3HHgo6cUouRzGwUK17t9Xk+CLWw=";
> +    };
> +    "geosite.dat" = fetchurl {
> +      url = "https://github.com/v2fly/domain-list-community/releases/download/20240331083526/dlc.dat";
> +      hash = "sha256-VERU038ETTDSH3cehI7n2VbMOyqZ9+BAQ022LXKI0y4=";
> +    };
> +    "geoip.db" = fetchurl {

This is packaged as https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/data/misc/sing-geoip/default.nix
