From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.msgraph-core: 1.2.0 -> 1.3.1, python313Packages.msgraph-sdk: 1.18.0 -> 1.20.0
Date: Mon, 10 Feb 2025 02:05:38 +0000
Message-ID: <380753.rc1948315628@nixpkgs.nixlore.dev>
In-Reply-To: <380753.patch.7147ab20f316@nixpkgs.nixlore.dev>
References: <380753@nixpkgs.nixlore.dev> <380753.patch.7147ab20f316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380753#discussion_r1948315628
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgraph-core/default.nix b/pkgs/development/python-modules/msgraph-core/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "msgraph-core";
> -  version = "1.2.0";
> +  version = "1.3.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
