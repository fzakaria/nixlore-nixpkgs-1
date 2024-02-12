From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{aiobotocore, aioboto3}: update
Date: Mon, 12 Feb 2024 05:25:01 +0000
Message-ID: <288209.rc1485759299@nixpkgs.nixlore.dev>
In-Reply-To: <288209.patch.f753ca8307e2@nixpkgs.nixlore.dev>
References: <288209@nixpkgs.nixlore.dev> <288209.patch.f753ca8307e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288209#discussion_r1485759299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiobotocore";
> -  version = "2.8.0";
> +  version = "2.11.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
