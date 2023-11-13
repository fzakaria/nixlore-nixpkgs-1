From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: use strictDeps
Date: Mon, 13 Nov 2023 19:24:19 +0000
Message-ID: <264569.rc1391585403@nixpkgs.nixlore.dev>
In-Reply-To: <264569.patch.3fbf12bd525a@nixpkgs.nixlore.dev>
References: <264569@nixpkgs.nixlore.dev> <264569.patch.3fbf12bd525a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264569#discussion_r1391585403
X-GitHub-Login: Artturin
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

```suggestion
    zlib
    bash
```

ran [diffing](https://github.com/Artturin/diffing) and there are unpatched bash shebangs
