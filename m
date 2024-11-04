From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Mon, 04 Nov 2024 22:55:30 +0000
Message-ID: <352258.rc1828503177@nixpkgs.nixlore.dev>
In-Reply-To: <352258.rc1826950748@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev> <352258.rc1826950748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258#discussion_r1828503177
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

Hmm. I don't know. That default was set in #55122.
