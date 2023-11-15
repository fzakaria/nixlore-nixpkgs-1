From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: use strictDeps
Date: Wed, 15 Nov 2023 18:26:20 +0000
Message-ID: <264569.rc1394615844@nixpkgs.nixlore.dev>
In-Reply-To: <264569.rc1391585403@nixpkgs.nixlore.dev>
References: <264569@nixpkgs.nixlore.dev> <264569.rc1391585403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264569#discussion_r1394615844
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
> @@ -18,9 +18,26 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
> -    glib gettext perl libgdiplus libX11 ncurses zlib python3 autoconf libtool
> +    glib
> +    gettext
> +    libgdiplus
> +    libX11
> +    ncurses
> +    zlib

Thanks!
