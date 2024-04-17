From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vulcan-api: 2.3.2 -> 2.4.0
Date: Wed, 17 Apr 2024 03:45:43 +0000
Message-ID: <302863.rc1568177163@nixpkgs.nixlore.dev>
In-Reply-To: <302863.patch.2877de9c38fb@nixpkgs.nixlore.dev>
References: <302863@nixpkgs.nixlore.dev> <302863.patch.2877de9c38fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302863#discussion_r1568177163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vulcan-api/default.nix b/pkgs/development/python-modules/vulcan-api/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "vulcan-api";
> -  version = "2.3.2";
> +  version = "2.4.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add `setuptools` to `build-system`
