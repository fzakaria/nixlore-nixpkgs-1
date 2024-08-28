From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:06:30 +0000
Message-ID: <336290.rc1734045156@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734031252@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734031252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734045156
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -1,34 +1,41 @@
> [...]
>    # requires a Darwin user to work on a nice way to do that via an override.
>    # See:
>    # https://github.com/scipy/scipy/blob/v1.14.0/scipy/meson.build#L194-L211
>    blas,
>    lapack,
> +  pybind11,
> +  pooch,
> +  xsimd,

> I followed the order of apparition in the derivation and grouped everything by category.

I understand that this is the rational, but still they could have been left there as they are `buildInputs` - you could have just added a `# buildInputs` title.
