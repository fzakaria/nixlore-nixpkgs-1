From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: init at 0.14.3
Date: Thu, 20 Jun 2024 13:10:20 +0000
Message-ID: <297134.rc1647552646@nixpkgs.nixlore.dev>
In-Reply-To: <297134.rc1647458923@nixpkgs.nixlore.dev>
References: <297134@nixpkgs.nixlore.dev> <297134.rc1647458923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297134#discussion_r1647552646
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  bindir = linkFarm "bindir" (lib.mapAttrs (_: p: "${lib.getBin p}/bin") {
> +    particl = particl-core;
> +    bitcoin = bitcoind;
> +    litecoin = litecoind;
> +    namecoin = namecoind;
> +    monero = monero-cli;
> +    wownero = wownero;
> +    # pivx = pivx;

Added.
