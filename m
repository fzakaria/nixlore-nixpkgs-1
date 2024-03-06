From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python311Packages.ratarmountcore: 0.6.0 -> 0.6.3
Date: Wed, 06 Mar 2024 02:21:13 +0000
Message-ID: <293224.rc1513730043@nixpkgs.nixlore.dev>
In-Reply-To: <293224.patch.8b5f61b6c423@nixpkgs.nixlore.dev>
References: <293224@nixpkgs.nixlore.dev> <293224.patch.8b5f61b6c423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293224#discussion_r1513730043
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
> @@ -15,19 +15,15 @@
>  
>  buildPythonPackage rec {
>    pname = "ratarmountcore";
> -  version = "0.6.0";
> +  version = "0.6.3";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and add setuptools to nativeBuildInputs.
