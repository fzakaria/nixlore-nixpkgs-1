From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.kiss-headers: fix format to pyproject
Date: Thu, 01 Feb 2024 12:14:37 +0000
Message-ID: <285534.rc1474362627@nixpkgs.nixlore.dev>
In-Reply-To: <285534.patch.d508f8120e1a@nixpkgs.nixlore.dev>
References: <285534@nixpkgs.nixlore.dev> <285534.patch.d508f8120e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285534#discussion_r1474362627
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiss-headers/default.nix b/pkgs/development/python-modules/kiss-headers/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, buildPythonPackage, fetchFromGitHub, requests, pytestCheckHook }:
> +{ lib, buildPythonPackage, fetchFromGitHub, hatchling, requests, pytestCheckHook }:
>  
>  buildPythonPackage rec {
>    pname = "kiss-headers";
>    version = "2.4.3";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
