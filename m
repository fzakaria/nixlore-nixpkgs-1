From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inquirer: 3.2.5 -> 3.3.0
Date: Fri, 09 Aug 2024 13:38:46 +0000
Message-ID: <327632.rc1711483758@nixpkgs.nixlore.dev>
In-Reply-To: <327632.patch.5dc649b2e7d7@nixpkgs.nixlore.dev>
References: <327632@nixpkgs.nixlore.dev> <327632.patch.5dc649b2e7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327632#discussion_r1711483758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inquirer/default.nix b/pkgs/development/python-modules/inquirer/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "inquirer";
> -  version = "3.2.5";
> +  version = "3.3.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
