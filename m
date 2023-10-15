From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geocat-viz: init at 2023.10.0
Date: Sun, 15 Oct 2023 08:10:02 +0000
Message-ID: <261160.rc1359808201@nixpkgs.nixlore.dev>
In-Reply-To: <261160.patch.8988ef40edf6@nixpkgs.nixlore.dev>
References: <261160@nixpkgs.nixlore.dev> <261160.patch.8988ef40edf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261160#discussion_r1359808201
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geocat-viz/default.nix b/pkgs/development/python-modules/geocat-viz/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    setuptools
> +    numpy
> +    xarray
> +    matplotlib
> +    cartopy
> +    pip
> +    setuptools-scm
> +  ];

Upstream mention some of those inputs as [runtime requirement](https://github.com/NCAR/geocat-viz/blob/main/setup.cfg#L38C1-L46C10). They goes into `propagatedBuildInputs`. `nativeBuildInputs` should cover `setup_requires`.
