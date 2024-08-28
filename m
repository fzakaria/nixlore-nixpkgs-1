From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:20:36 +0000
Message-ID: <336290.rc1734059242@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734031252@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734031252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734059242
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

> > I'm sorry, I value much more small diffs then completely arbitrary orderings of inputs.
> 
> This is very legit. I tend to do those changes when I have to touch the derivation in question because I feel like they do not deserve their own PRs. If you would rather have them in a separate one, it would be perfectly fair.

It's OK, you got me convinced mostly.
