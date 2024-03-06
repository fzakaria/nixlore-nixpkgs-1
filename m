From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jwcrypto: 1.5.4 -> 1.5.5
Date: Wed, 06 Mar 2024 05:00:29 +0000
Message-ID: <293661.rc1513820166@nixpkgs.nixlore.dev>
In-Reply-To: <293661.patch.9289161fe8fd@nixpkgs.nixlore.dev>
References: <293661@nixpkgs.nixlore.dev> <293661.patch.9289161fe8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293661#discussion_r1513820166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jwcrypto/default.nix b/pkgs/development/python-modules/jwcrypto/default.nix
> @@ -11,14 +11,14 @@
>  
>  buildPythonPackage rec {
>    pname = "jwcrypto";
> -  version = "1.5.4";
> +  version = "1.5.5";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
