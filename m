From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meep: 1.30.0 -> 1.30.1
Date: Sun, 25 May 2025 02:22:57 +0000
Message-ID: <410577.rc2106065036@nixpkgs.nixlore.dev>
In-Reply-To: <410577.patch.802c794335c5@nixpkgs.nixlore.dev>
References: <410577@nixpkgs.nixlore.dev> <410577.patch.802c794335c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410577#discussion_r2106065036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -35,13 +35,13 @@ assert !lapack.isILP64;
> [...]
>  buildPythonPackage rec {
>    pname = "meep";
> -  version = "1.30.0";
> +  version = "1.30.1";
>  
>    src = fetchFromGitHub {
>      owner = "NanoComp";
>      repo = pname;

```suggestion
    repo = "meep";
```
https://github.com/NixOS/nixpkgs/issues/277994
