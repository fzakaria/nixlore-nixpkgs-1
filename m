From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.5.12 -> 1.5.16
Date: Sun, 07 Apr 2024 13:53:17 +0000
Message-ID: <302129.rc1554980600@nixpkgs.nixlore.dev>
In-Reply-To: <302129.rc1554635097@nixpkgs.nixlore.dev>
References: <302129@nixpkgs.nixlore.dev> <302129.rc1554635097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302129#discussion_r1554980600
X-GitHub-Login: sinavir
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

Turns out we should use the second option according to what I read. I pushed an implementation accordingly
