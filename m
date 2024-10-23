From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.deepdiff: 7.0.1 -> 8.0.1
Date: Wed, 23 Oct 2024 02:03:08 +0000
Message-ID: <348567.rc1811659084@nixpkgs.nixlore.dev>
In-Reply-To: <348567.patch.6954bb679831@nixpkgs.nixlore.dev>
References: <348567@nixpkgs.nixlore.dev> <348567.patch.6954bb679831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348567#discussion_r1811659084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -2,44 +2,60 @@
> [...]
> +  pandas,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "deepdiff";
> -  version = "7.0.1";
> -  format = "setuptools";
> +  version = "8.0.0";

```suggestion
  version = "8.0.1";
```
