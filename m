From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluemap: 3.21 -> 5.4
Date: Sun, 04 Aug 2024 23:30:45 +0000
Message-ID: <332245.rc1703416238@nixpkgs.nixlore.dev>
In-Reply-To: <332245.patch.32f34d13c2ed@nixpkgs.nixlore.dev>
References: <332245@nixpkgs.nixlore.dev> <332245.patch.32f34d13c2ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332245#discussion_r1703416238
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/bluemap.nix b/nixos/modules/services/web-servers/bluemap.nix
> @@ -25,11 +25,15 @@ let
>      "core.conf" = coreConfig;
>      "webapp.conf" = webappConfig;
>      "webserver.conf" = webserverConfig;
> -    "resourcepacks" = pkgs.linkFarm "resourcepacks" cfg.resourcepacks;
> +    "packs" = pkgs.linkFarm "packs" cfg.resourcepacks;

It also needs "addons" or it'll be unhappy
