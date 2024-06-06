From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.zope-testbrowser: 6.0 -> 7.0
Date: Thu, 06 Jun 2024 17:59:44 +0000
Message-ID: <317276.rc1629993416@nixpkgs.nixlore.dev>
In-Reply-To: <317276.patch.05e21c94d713@nixpkgs.nixlore.dev>
References: <317276@nixpkgs.nixlore.dev> <317276.patch.05e21c94d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317276#discussion_r1629993416
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zope-testbrowser/default.nix b/pkgs/development/python-modules/zope-testbrowser/default.nix
> @@ -20,14 +20,14 @@
> [...]
>  
>    format = "setuptools";
>  
>    src = fetchPypi {
>      pname = "zope.testbrowser";
>      inherit version;
> -    sha256 = "sha256-RLd6XpA3q+3DZHai6j3H6XTWE85Sk913zAL4iO4x+ho=";
> +    sha256 = "sha256-WTbSoNd9h4HQATWP0LEUYShbAtxuOzJLhMHtkyax/z8=";

```suggestion
    hash = "sha256-WTbSoNd9h4HQATWP0LEUYShbAtxuOzJLhMHtkyax/z8=";
```
