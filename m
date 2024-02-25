From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ton: 2023.10 -> 2024.01
Date: Sun, 25 Feb 2024 11:54:07 +0000
Message-ID: <291241.rc1501804484@nixpkgs.nixlore.dev>
In-Reply-To: <291241.rc1501779252@nixpkgs.nixlore.dev>
References: <291241@nixpkgs.nixlore.dev> <291241.rc1501779252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291241#discussion_r1501804484
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ton/default.nix b/pkgs/applications/blockchains/ton/default.nix
> @@ -35,8 +37,10 @@ stdenv.mkDerivation rec {
> [...]
>      gperf
>      libmicrohttpd
> +    libsodium
>      openssl
>      readline
> +    secp256k1
>      zlib
>    ];

Added `broken = ` mark on darwin.
