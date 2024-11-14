From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Thu, 14 Nov 2024 04:10:58 +0000
Message-ID: <355231.rc1841534187@nixpkgs.nixlore.dev>
In-Reply-To: <355231.patch.95c217af2622@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev> <355231.patch.95c217af2622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#discussion_r1841534187
X-GitHub-Login: RossComputerGuy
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

I think these should be replaced with throws. Take a look at `mod_dnssd` which is a few lines down for an example.
