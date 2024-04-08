From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.5.12 -> 1.5.16
Date: Mon, 08 Apr 2024 13:06:12 +0000
Message-ID: <302129.rc1555815429@nixpkgs.nixlore.dev>
In-Reply-To: <302129.patch.0b854fe73926@nixpkgs.nixlore.dev>
References: <302129@nixpkgs.nixlore.dev> <302129.patch.0b854fe73926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302129#discussion_r1555815429
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -132,9 +131,14 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
> [...]
> +    mock
>      pytestCheckHook
> +    pytest-xdist
> +    pytest-asyncio
> +    pytest-cov
>      pytest-django
>      pytest-factoryboy
> +    pytest-html

```suggestion
    pytestCheckHook
    mock
    pytest-asyncio
    pytest-cov
    pytest-django
    pytest-factoryboy
    pytest-html
    pytest-xdist
```
