From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 05:52:00 +0000
Message-ID: <336290.rc1734031252@nixpkgs.nixlore.dev>
In-Reply-To: <336290.patch.34123fcafb67@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.patch.34123fcafb67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734031252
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

What is the value in moving these here?
