From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-ptrace: 0.9.8 -> 0.9.9
Date: Thu, 14 Mar 2024 01:32:46 +0000
Message-ID: <295742.rc1524095354@nixpkgs.nixlore.dev>
In-Reply-To: <295742.patch.fbecf06d81b1@nixpkgs.nixlore.dev>
References: <295742@nixpkgs.nixlore.dev> <295742.patch.fbecf06d81b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295742#discussion_r1524095354
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ptrace/default.nix b/pkgs/development/python-modules/python-ptrace/default.nix
> @@ -6,12 +6,12 @@
>  
>  buildPythonPackage rec {
>    pname = "python-ptrace";
> -  version = "0.9.8";
> +  version = "0.9.9";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
