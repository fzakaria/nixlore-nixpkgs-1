From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sat, 08 Mar 2025 18:17:04 +0000
Message-ID: <384912.rc1986128459@nixpkgs.nixlore.dev>
In-Reply-To: <384912.patch.b5b947faefc2@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.patch.b5b947faefc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986128459
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -32,27 +35,32 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook
>      autoconf-archive
> -    pkg-config
> -  ];
> -  buildInputs = [
> -    SDL
> -    glib
> +    pkgconf

Do we need pkgconf specifically?
