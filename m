From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.smart-meter-texas: 0.5.3 -> 0.5.5
Date: Wed, 01 May 2024 02:02:22 +0000
Message-ID: <308117.rc1585794150@nixpkgs.nixlore.dev>
In-Reply-To: <308117.patch.58477cf06dc7@nixpkgs.nixlore.dev>
References: <308117@nixpkgs.nixlore.dev> <308117.patch.58477cf06dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308117#discussion_r1585794150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smart-meter-texas/default.nix b/pkgs/development/python-modules/smart-meter-texas/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "smart-meter-texas";
> -  version = "0.5.3";
> +  version = "0.5.5";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
