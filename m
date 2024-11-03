From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Sun, 03 Nov 2024 10:35:14 +0000
Message-ID: <352258.rc1826950748@nixpkgs.nixlore.dev>
In-Reply-To: <352258.patch.6b571301b63b@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev> <352258.patch.6b571301b63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258#discussion_r1826950748
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
> @@ -91,7 +91,7 @@ let
>            auto: Same as iface, but instead of manually specifying the outgoing
>              interface, check for a matching route in /proc/net/ipv6_route.
>          '';
> -        default = "auto";
> +        default = "static";

Why change the default?
