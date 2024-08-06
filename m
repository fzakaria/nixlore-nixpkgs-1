From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyfwup: 0.5.0 -> 0.5.2
Date: Tue, 06 Aug 2024 18:03:06 +0000
Message-ID: <332596.rc1705926306@nixpkgs.nixlore.dev>
In-Reply-To: <332596.patch.1de931f2335c@nixpkgs.nixlore.dev>
References: <332596@nixpkgs.nixlore.dev> <332596.patch.1de931f2335c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332596#discussion_r1705926306
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfwup/default.nix b/pkgs/development/python-modules/pyfwup/default.nix
> @@ -22,20 +21,20 @@ buildPythonPackage rec {
> [...]
>      rev = "refs/tags/${version}";
> -    hash = "sha256-HZaR7X19kWb8w/VcnRHReGPkUBQ/u89BjmkTPpayoxE=";
> +    hash = "sha256-pC4yVojOj/MiuN3FE7hAY6Jv4bH9SVE5DJLP9mWJoLc=";
>    };
>  
> +  build-system = [
> +    setuptools
> +    setuptools-git-versioning

Please patch out setuptools-git-versioning. Grepping for it should reveal how.
