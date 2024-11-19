From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Tue, 19 Nov 2024 14:17:15 +0000
Message-ID: <355231.rc1848448266@nixpkgs.nixlore.dev>
In-Reply-To: <355231.rc1841534187@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev> <355231.rc1841534187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#discussion_r1848448266
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -768,9 +768,12 @@ mapAliases {
> [...]
> -  minetestclient_5 = minetestclient; # Added 2023-12-11
> -  minetestserver_5 = minetestserver; # Added 2023-12-11
> +  minetest = luanti; # Added 2024-11-11
> +  minetestclient = luanticlient; # Added 2024-11-11
> +  minetestserver = luantiserver; # Added 2024-11-11
> +  minetest-touch = luanticlient; # Added 2024-08-12
> +  minetestclient_5 = luanticlient; # Added 2023-12-11
> +  minetestserver_5 = luantiserver; # Added 2023-12-11

Thanks. I'm tweaking them to throws and fixing the formatting complaint

Any thoughts from people on dropping the `_5` items completely vs adding a `luanticlient_5` alias?
Also what to do with `minetest-touch`.
And maybe while we're renaming stuff, `minetestclient` -> `luanti-client` would be nice IMO

cc @fpletz @fgaz
