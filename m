From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llfuse: 1.5.0 -> 1.5.1
Date: Sat, 31 Aug 2024 22:30:25 +0000
Message-ID: <338642.rc1739928557@nixpkgs.nixlore.dev>
In-Reply-To: <338642.patch.db088d92e31f@nixpkgs.nixlore.dev>
References: <338642@nixpkgs.nixlore.dev> <338642.patch.db088d92e31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338642#discussion_r1739928557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "llfuse";
> -  version = "1.5.0";
> +  version = "1.5.1";
>  
>    format = "pyproject";

```suggestion
  pyproject = true;
```
