From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyomo: 6.8.2 -> 6.9.1
Date: Wed, 26 Mar 2025 09:48:27 +0000
Message-ID: <386343.rc2013753955@nixpkgs.nixlore.dev>
In-Reply-To: <386343.patch.ace10784a9fb@nixpkgs.nixlore.dev>
References: <386343@nixpkgs.nixlore.dev> <386343.patch.ace10784a9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386343#discussion_r2013753955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyomo";
> -  version = "6.8.2";
> +  version = "6.9.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
