From: "Red54" <Red54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndppd: 0.2.5 -> 0.2.5.43
Date: Mon, 04 Nov 2024 01:57:20 +0000
Message-ID: <352258.rc1827124179@nixpkgs.nixlore.dev>
In-Reply-To: <352258.rc1826950748@nixpkgs.nixlore.dev>
References: <352258@nixpkgs.nixlore.dev> <352258.rc1826950748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352258#discussion_r1827124179
X-GitHub-Login: Red54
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

I mentioned it in the commit message, didn't you see it?
https://github.com/NixOS/nixpkgs/pull/352258/commits/47a329f255e60725bbd86451b9415e802e6114cd
https://manpages.opensuse.org/Tumbleweed/ndppd/ndppd.conf.5.en.html#static
Instead I'm asking why the default was set to "auto"?
