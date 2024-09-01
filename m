From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-bsblan: 0.5.18 -> 0.6.2
Date: Sun, 01 Sep 2024 05:39:51 +0000
Message-ID: <333892.rc1739978518@nixpkgs.nixlore.dev>
In-Reply-To: <333892.patch.44e4f595340e@nixpkgs.nixlore.dev>
References: <333892@nixpkgs.nixlore.dev> <333892.patch.44e4f595340e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333892#discussion_r1739978518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
> @@ -17,33 +18,35 @@
> [...]
>  buildPythonPackage rec {
>    pname = "python-bsblan";
> -  version = "0.5.18";
> -  format = "pyproject";
> +  version = "0.6.00";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.12";
```
https://github.com/liudger/python-bsblan/blob/v0.6.2/pyproject.toml#L28
