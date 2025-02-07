From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Fri, 07 Feb 2025 14:29:12 +0000
Message-ID: <366190.rc1946618121@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1946512947@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1946512947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1946618121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -152,7 +152,7 @@ mapAliases {
>    bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
>    bitcoin-unlimited = throw "bitcoin-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
>    bitcoind-unlimited = throw "bitcoind-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
> -  bird = bird2; # Added 2025-01-11
> +  bird = bird3; # Added 2025-01-11

> services.bird2 has been renamed to services.bird and **the default bird package has been switched to bird3**.

I think this can be easily read either way, like that the package in the module was only changed.
