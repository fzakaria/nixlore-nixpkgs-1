From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sun, 09 Mar 2025 06:13:53 +0000
Message-ID: <384912.rc1986228332@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1986128459@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1986128459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986228332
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

Yeah I definitely prefer that solution because otherwise we'd have to do this on EVERY PACKAGE.
