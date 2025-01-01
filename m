From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.numpy-stl: 3.1.2 -> 3.2.0
Date: Wed, 01 Jan 2025 16:29:35 +0000
Message-ID: <364451.rc1900427965@nixpkgs.nixlore.dev>
In-Reply-To: <364451.patch.735c7f4c6e22@nixpkgs.nixlore.dev>
References: <364451@nixpkgs.nixlore.dev> <364451.patch.735c7f4c6e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364451#discussion_r1900427965
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy-stl/default.nix b/pkgs/development/python-modules/numpy-stl/default.nix
> @@ -12,15 +12,15 @@
>  
>  buildPythonPackage rec {
>    pname = "numpy-stl";
> -  version = "3.1.2";
> +  version = "3.2.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
