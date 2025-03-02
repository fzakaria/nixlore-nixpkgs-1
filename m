From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-technove: 1.3.1 -> 2.0.0
Date: Sun, 02 Mar 2025 20:27:54 +0000
Message-ID: <385218.rc1976709118@nixpkgs.nixlore.dev>
In-Reply-To: <385218.patch.92bc7d539061@nixpkgs.nixlore.dev>
References: <385218@nixpkgs.nixlore.dev> <385218.patch.92bc7d539061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385218#discussion_r1976709118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-technove/default.nix b/pkgs/development/python-modules/python-technove/default.nix
> @@ -25,7 +25,7 @@ buildPythonPackage rec {
>      owner = "Moustachauve";
>      repo = "pytechnove";
>      tag = "v${version}";
> -    hash = "sha256-umtM2fIyEiimt/X2SvgqjaTYGutvJHkSJ3pRfwSbOfQ=";
> +    hash = "sha256-LgrydBgx68HP8yaywkMMeS71VqhilYGODppBZbdkssQ=";
>    };
>  
>    postPatch = ''

Replace with `pytest-cov-stub`.
