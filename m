From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Mon, 16 Dec 2024 22:42:31 +0000
Message-ID: <365695.rc1887672348@nixpkgs.nixlore.dev>
In-Reply-To: <365695.patch.a22391614af8@nixpkgs.nixlore.dev>
References: <365695@nixpkgs.nixlore.dev> <365695.patch.a22391614af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365695#discussion_r1887672348
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -13,39 +13,63 @@
> [...]
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      numpy
>      joblib

```suggestion
```
