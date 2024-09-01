From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fyta-cli: 0.5.1 -> 0.6.6
Date: Sun, 01 Sep 2024 05:52:15 +0000
Message-ID: <335893.rc1739979984@nixpkgs.nixlore.dev>
In-Reply-To: <335893.patch.a8b20c3c6d25@nixpkgs.nixlore.dev>
References: <335893@nixpkgs.nixlore.dev> <335893.patch.a8b20c3c6d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335893#discussion_r1739979984
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fyta-cli/default.nix b/pkgs/development/python-modules/fyta-cli/default.nix
> @@ -4,12 +4,13 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "fyta-cli";
> -  version = "0.5.1";
> +  version = "0.6.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.11";
```
