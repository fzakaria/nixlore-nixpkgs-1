From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-cases: 3.8.6 -> 3.9.1
Date: Fri, 20 Jun 2025 17:28:53 +0000
Message-ID: <418415.rc2159423278@nixpkgs.nixlore.dev>
In-Reply-To: <418415.patch.16be21b1e4f4@nixpkgs.nixlore.dev>
References: <418415@nixpkgs.nixlore.dev> <418415.patch.16be21b1e4f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418415#discussion_r2159423278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-cases/default.nix b/pkgs/development/python-modules/pytest-cases/default.nix
> @@ -11,15 +11,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-cases";
> -  version = "3.8.6";
> +  version = "3.9.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
