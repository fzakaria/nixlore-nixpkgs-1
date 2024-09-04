From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Wed, 04 Sep 2024 21:56:08 +0000
Message-ID: <327446.rc1744548080@nixpkgs.nixlore.dev>
In-Reply-To: <327446.rc1740158089@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.rc1740158089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1744548080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  build-system = [
> +    cython_0
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    guidata
> +    # Doesn't support numpy_1

> You're sure? [PlotPyStack/PlotPy@`v2.6.2`/pyproject.toml#L8-L9](https://github.com/PlotPyStack/PlotPy/blob/v2.6.2/pyproject.toml?rgh-link-date=2024-09-01T16%3A28%3A34Z#L8-L9)

Haha thanks for the link - that's another argument for me to not propagate `numpy_1` nor `numpy_2` even for this package - to allow the user to choose!
