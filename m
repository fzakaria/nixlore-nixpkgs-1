From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zope-testbrowser: 6.0 -> 7.0
Date: Thu, 06 Jun 2024 17:38:04 +0000
Message-ID: <317276.rc1629967024@nixpkgs.nixlore.dev>
In-Reply-To: <317276.patch.05e21c94d713@nixpkgs.nixlore.dev>
References: <317276@nixpkgs.nixlore.dev> <317276.patch.05e21c94d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317276#discussion_r1629967024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zope-testbrowser/default.nix b/pkgs/development/python-modules/zope-testbrowser/default.nix
> @@ -20,14 +20,14 @@
>  
>  buildPythonPackage rec {
>    pname = "zope-testbrowser";
> -  version = "6.0";
> +  version = "7.0";
>  
>    format = "setuptools";

```suggestion
  pyproject = true;
```
