From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jaraco-test: 5.3.0 -> 5.4.0
Date: Thu, 21 Mar 2024 01:03:35 +0000
Message-ID: <297588.rc1533111032@nixpkgs.nixlore.dev>
In-Reply-To: <297588.patch.0d21a26bc84d@nixpkgs.nixlore.dev>
References: <297588@nixpkgs.nixlore.dev> <297588.patch.0d21a26bc84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297588#discussion_r1533111032
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-test/default.nix b/pkgs/development/python-modules/jaraco-test/default.nix
> @@ -14,15 +14,15 @@
>  
>  buildPythonPackage rec {
>    pname = "jaraco-test";
> -  version = "5.3.0";
> +  version = "5.4.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
