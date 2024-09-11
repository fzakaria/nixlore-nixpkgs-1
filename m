From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mypy: 1.10.1 -> 1.11.2
Date: Wed, 11 Sep 2024 09:53:18 +0000
Message-ID: <336875.rc1753861790@nixpkgs.nixlore.dev>
In-Reply-To: <336875.patch.4fef1bd39a67@nixpkgs.nixlore.dev>
References: <336875@nixpkgs.nixlore.dev> <336875.patch.4fef1bd39a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336875#discussion_r1753861790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -131,6 +131,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Optional static typing for Python";
>      homepage = "https://www.mypy-lang.org";
> +    changelog = "https://github.com/python/mypy/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/python/mypy/blob/${src.rev}/CHANGELOG.md";
```
