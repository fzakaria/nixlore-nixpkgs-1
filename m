From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.coqpit: 0.1.2 -> 0.2.0
Date: Tue, 11 Feb 2025 05:23:26 +0000
Message-ID: <380934.rc1950248933@nixpkgs.nixlore.dev>
In-Reply-To: <380934.patch.c47025baf762@nixpkgs.nixlore.dev>
References: <380934@nixpkgs.nixlore.dev> <380934.patch.c47025baf762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380934#discussion_r1950248933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coqpit/default.nix b/pkgs/development/python-modules/coqpit/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "coqpit-config";
> -  version = "0.1.2";
> +  version = "0.2.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
