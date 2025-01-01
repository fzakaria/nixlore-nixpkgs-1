From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ndppd: 0.2.5 -> 0.2.6
Date: Wed, 01 Jan 2025 14:56:46 +0000
Message-ID: <355605.rc1900413564@nixpkgs.nixlore.dev>
In-Reply-To: <355605.patch.fa6b546013cc@nixpkgs.nixlore.dev>
References: <355605@nixpkgs.nixlore.dev> <355605.patch.fa6b546013cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355605#discussion_r1900413564
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
> @@ -91,7 +100,7 @@ let
>            auto: Same as iface, but instead of manually specifying the outgoing
>              interface, check for a matching route in /proc/net/ipv6_route.
>          '';
> -        default = "auto";
> +        default = "static";

I think this change should be documented in the 25.05 release notes.
