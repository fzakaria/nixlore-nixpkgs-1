From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:03:25 +0000
Message-ID: <336290.rc1734042646@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734030210@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734030210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734042646
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -95,22 +102,23 @@ buildPythonPackage {
> [...]
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      # Minimal version required according to:
> +      # https://github.com/scipy/scipy/blob/v1.14.0/scipy/meson.build#L185-L188
> +      (xcbuild.override {
> +        sdkVer = "13.3";
> +      })
> +    ];

Well, I also sometimes don't, but it is the new official formatting from now on.
We might better just get used to it.
