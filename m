From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunicu: init at 0.5.53
Date: Fri, 08 Nov 2024 20:21:32 +0000
Message-ID: <354164.rc1835020106@nixpkgs.nixlore.dev>
In-Reply-To: <354164.rc1833992085@nixpkgs.nixlore.dev>
References: <354164@nixpkgs.nixlore.dev> <354164.rc1833992085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354164#discussion_r1835020106
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cunicu/package.nix b/pkgs/by-name/cu/cunicu/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    description = "A zeroconf peer-to-peer mesh VPN using Wireguard® and Interactive Connectivity Establishment (ICE)";
> +    homepage = "https://cunicu.li";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ stv0g ];
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Fixed in 295d96d041d31a0301f5f7b5599a232e5a537f3c
