From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.5.12 -> 1.5.16
Date: Sat, 06 Apr 2024 16:17:39 +0000
Message-ID: <302129.rc1554635097@nixpkgs.nixlore.dev>
In-Reply-To: <302129.patch.0b854fe73926@nixpkgs.nixlore.dev>
References: <302129@nixpkgs.nixlore.dev> <302129.patch.0b854fe73926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302129#discussion_r1554635097
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -133,8 +124,13 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
> [...]
>      pytestCheckHook
> +    pytest-asyncio
> +    pytest-cov
>      pytest-django
>      pytest-factoryboy
> +    pytest-html
> +    pytest-xdist
> +    mock

Please sort the list.

I also wonder whether `pytest-xdist` should be used on Hydra.
