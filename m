From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Sun, 23 Nov 2025 04:16:12 +0000
Message-ID: <407592.rc2553762789@nixpkgs.nixlore.dev>
In-Reply-To: <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2553762789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -47,14 +54,25 @@ in
> [...]
>        };
>  
> +      package = mkPackageOption pkgs "Shadowsocks" {
> +        default = "shadowsocks-libev";
> +      };
> +
>        localAddress = mkOption {
> -        type = types.coercedTo types.str singleton (types.listOf types.str);

This seems a bit unrelated, why not an extra commit?
