From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Wed, 12 Jun 2024 21:08:29 +0000
Message-ID: <310617.rc1637092712@nixpkgs.nixlore.dev>
In-Reply-To: <310617.r2114214553@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.r2114214553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637092712
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babeltrace/default.nix b/pkgs/development/python-modules/babeltrace/default.nix
> @@ -2,10 +2,11 @@
> [...]
>  , babeltrace
>  , swig2
> +, setuptools
>  }:
>  
>  toPythonModule (babeltrace.overrideAttrs ({ nativeBuildInputs ? [ ], configureFlags ? [ ], ... }: {
> -  nativeBuildInputs = nativeBuildInputs ++ [ swig2 ];
> +  nativeBuildInputs = nativeBuildInputs ++ [ swig2 setuptools ];

Fix this up to the `python312Packages.babeltrace: init` commits.
