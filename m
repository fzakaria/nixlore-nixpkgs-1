From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pybigwig: 0.3.22 -> 0.3.23
Date: Sat, 06 Jul 2024 20:17:08 +0000
Message-ID: <322271.rc1667432104@nixpkgs.nixlore.dev>
In-Reply-To: <322271.patch.06d78b7bf608@nixpkgs.nixlore.dev>
References: <322271@nixpkgs.nixlore.dev> <322271.patch.06d78b7bf608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322271#discussion_r1667432104
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pybigwig";
> -  version = "0.3.22";
> +  version = "0.3.23";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
