From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.authlib: 1.3.1 -> 1.3.2
Date: Sun, 01 Sep 2024 06:00:26 +0000
Message-ID: <338531.rc1739981017@nixpkgs.nixlore.dev>
In-Reply-To: <338531.patch.74103a35c479@nixpkgs.nixlore.dev>
References: <338531@nixpkgs.nixlore.dev> <338531.patch.74103a35c479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338531#discussion_r1739981017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "authlib";
> -  version = "1.3.1";
> +  version = "1.3.2";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
