From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: init at 0.14.3
Date: Mon, 27 Jan 2025 15:32:57 +0000
Message-ID: <297134.rc1930726013@nixpkgs.nixlore.dev>
In-Reply-To: <297134.patch.e49163e2aaad@nixpkgs.nixlore.dev>
References: <297134@nixpkgs.nixlore.dev> <297134.patch.e49163e2aaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297134#discussion_r1930726013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      });
> +  bindir = linkFarm "bindir" (
> +    lib.mapAttrs (_: p: "${lib.getBin p}/bin") {
> +      particl = particl-core;
> +      bitcoin = bitcoind;
> +      namecoin = namecoind;
> +      monero = monero-cli;
> +      wownero = wownero;

wownero currently fails to build because of a boost update.
