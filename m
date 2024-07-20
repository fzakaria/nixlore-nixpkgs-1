From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sanic-testing: 23.12.0 -> 24.6.0
Date: Sat, 20 Jul 2024 07:47:35 +0000
Message-ID: <328589.rc1685303264@nixpkgs.nixlore.dev>
In-Reply-To: <328589.patch.13f2db217286@nixpkgs.nixlore.dev>
References: <328589@nixpkgs.nixlore.dev> <328589.patch.13f2db217286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328589#discussion_r1685303264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic-testing/default.nix b/pkgs/development/python-modules/sanic-testing/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "sanic-testing";
> -  version = "23.12.0";
> +  version = "24.6.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
