From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] got: 0.106 -> 0.108, format, use nix-update-script, fix darwin build
Date: Sat, 25 Jan 2025 21:46:18 +0000
Message-ID: <360965.rc1929614607@nixpkgs.nixlore.dev>
In-Reply-To: <360965.rc1929611072@nixpkgs.nixlore.dev>
References: <360965@nixpkgs.nixlore.dev> <360965.rc1929611072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360965#discussion_r1929614607
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -1,44 +1,51 @@
> [...]
> +    libressl
> +    libbsd
> +    libevent
> +    libuuid
> +    libmd
> +    zlib
> +    ncurses
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libossp_uuid apple-sdk_15 ];

No, it wasn't. Thanks for catching that 👍
