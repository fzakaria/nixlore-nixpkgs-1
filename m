From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 13:42:15 +0000
Message-ID: <417435.rc2172077577@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172077577
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    "-DOTBR_BORDER_ROUTING=ON"
> +    "-DOTBR_BACKBONE_ROUTER=ON"
> +
> +    "-DOTBR_DUA_ROUTING=ON"
> +    "-DOTBR_FEATURE_FLAGS=ON"
> +    "-DOTBR_REST=ON"
> +    
> +    "-DOTBR_OPENWRT=OFF"

This is already [off by default](https://github.com/openthread/ot-br-posix/blob/db75f677ea92019e4de35d498fa65da2a37cbcd3/etc/cmake/options.cmake#L81-L84)
