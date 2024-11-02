From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.marimo: 0.9.1 -> 0.9.14; fix
Date: Sat, 02 Nov 2024 07:40:14 +0000
Message-ID: <353022.rc1826519444@nixpkgs.nixlore.dev>
In-Reply-To: <353022.rc1826401003@nixpkgs.nixlore.dev>
References: <353022@nixpkgs.nixlore.dev> <353022.rc1826401003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353022#discussion_r1826519444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -19,32 +23,33 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "marimo";
> -  version = "0.9.1";
> +  version = "0.9.14";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";

I have been removing those lately as they are more annoying than useful.
People often forget to update them.
Also, we technically only support python 3.11 and 3.12. So, as long as the package is supported for those versions, we don't really need to bother.
