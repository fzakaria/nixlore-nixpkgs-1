From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygti: 0.9.4 -> 0.10.0
Date: Tue, 11 Feb 2025 23:28:14 +0000
Message-ID: <381303.rc1951748631@nixpkgs.nixlore.dev>
In-Reply-To: <381303.patch.e7f18964af37@nixpkgs.nixlore.dev>
References: <381303@nixpkgs.nixlore.dev> <381303.patch.e7f18964af37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381303#discussion_r1951748631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygti/default.nix b/pkgs/development/python-modules/pygti/default.nix
> @@ -11,15 +11,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pygti";
> -  version = "0.9.4";
> +  version = "0.10.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
