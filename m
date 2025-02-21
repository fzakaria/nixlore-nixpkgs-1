From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcini: init at 2.1.1
Date: Fri, 21 Feb 2025 13:58:25 +0000
Message-ID: <377989.rc1965518724@nixpkgs.nixlore.dev>
In-Reply-To: <377989.patch.6fb7a0ee4f7f@nixpkgs.nixlore.dev>
References: <377989@nixpkgs.nixlore.dev> <377989.patch.6fb7a0ee4f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377989#discussion_r1965518724
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcini/package.nix b/pkgs/by-name/li/libcini/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      SDL2
> +      SDL2_ttf
> +    ];
> +
> +  patches = [ ];
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${SDL2.dev}/include/SDL2" ];
> +  cmakeFlags = [ ];

Can probably be removed
