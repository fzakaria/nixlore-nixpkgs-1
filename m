From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio: Add Hugepages support
Date: Mon, 06 Nov 2023 22:20:25 +0000
Message-ID: <265887.rc1384096229@nixpkgs.nixlore.dev>
In-Reply-To: <265887.patch.2e683ee00535@nixpkgs.nixlore.dev>
References: <265887@nixpkgs.nixlore.dev> <265887.patch.2e683ee00535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265887#discussion_r1384096229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -225,9 +227,19 @@ let
>          wayland
>        ];
>  
> +      optimizationArgs =  ''
> +        --prefix LD_PRELOAD : ${mimalloc}/lib/libmimalloc.so       \

Is this a trick that is commonly used in this game community?
