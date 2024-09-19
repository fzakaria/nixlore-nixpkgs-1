From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ntc-templates: 6.0.0 -> 7.5.0
Date: Thu, 19 Sep 2024 04:08:12 +0000
Message-ID: <342956.rc1766118894@nixpkgs.nixlore.dev>
In-Reply-To: <342956.patch.7b40f54d169a@nixpkgs.nixlore.dev>
References: <342956@nixpkgs.nixlore.dev> <342956.patch.7b40f54d169a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342956#discussion_r1766118894
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ntc-templates/default.nix b/pkgs/development/python-modules/ntc-templates/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ntc-templates";
> -  version = "6.0.0";
> +  version = "7.0.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
