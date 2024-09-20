From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dask-awkward: 2024.7.0 -> 2024.9.0
Date: Fri, 20 Sep 2024 04:53:42 +0000
Message-ID: <343174.rc1767980665@nixpkgs.nixlore.dev>
In-Reply-To: <343174.patch.297f1bc1727a@nixpkgs.nixlore.dev>
References: <343174@nixpkgs.nixlore.dev> <343174.patch.297f1bc1727a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343174#discussion_r1767980665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
> @@ -37,7 +37,7 @@ buildPythonPackage rec {
>      owner = "dask-contrib";
>      repo = "dask-awkward";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-xy3rq/gXQUtquvyWSCcBjZ+gUYT3RzxMgXThyT6Fwec=";
> +    hash = "sha256-4CwixPj0bJHVjnwZ7fPkRdiDHs8/IzvNlwSPynXvcAo=";
>    };
>  
>    pythonRelaxDeps = [ "awkward" ];

```suggestion
```
not needed anymore
