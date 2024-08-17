From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.distributed: 2024.8.0 -> 2024.8.1
Date: Sat, 17 Aug 2024 11:10:03 +0000
Message-ID: <335324.rc1720759506@nixpkgs.nixlore.dev>
In-Reply-To: <335324.patch.6781c03fc05b@nixpkgs.nixlore.dev>
References: <335324@nixpkgs.nixlore.dev> <335324.patch.6781c03fc05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335324#discussion_r1720759506
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
> @@ -25,7 +25,7 @@
>  
>  buildPythonPackage rec {
>    pname = "distributed";
> -  version = "2024.8.0";
> +  version = "2024.8.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
