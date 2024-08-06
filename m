From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paver/nose: remove nose and modernize
Date: Tue, 06 Aug 2024 05:14:52 +0000
Message-ID: <330858.rc1704919735@nixpkgs.nixlore.dev>
In-Reply-To: <330858.patch.19746f90d9cf@nixpkgs.nixlore.dev>
References: <330858@nixpkgs.nixlore.dev> <330858.patch.19746f90d9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330858#discussion_r1704919735
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paver/default.nix b/pkgs/development/python-modules/paver/default.nix
> @@ -24,21 +24,24 @@ buildPythonPackage rec {
> [...]
> -    # Test depends on distutils
> +    # Tests depend on distutils
>      "paver/tests/test_setuputils.py"
> +    "paver/tests/test_doctools.py"
> +    "paver/tests/test_tasks.py"
>    ];
>  
>    meta = with lib; {

```suggestion
  meta = {
```
