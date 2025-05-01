From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pep8-naming: 0.14.1 -> 0.15.0
Date: Thu, 01 May 2025 20:00:10 +0000
Message-ID: <403180.rc2070731634@nixpkgs.nixlore.dev>
In-Reply-To: <403180.patch.9dadf4be1b0a@nixpkgs.nixlore.dev>
References: <403180@nixpkgs.nixlore.dev> <403180.patch.9dadf4be1b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403180#discussion_r2070731634
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep8-naming/default.nix b/pkgs/development/python-modules/pep8-naming/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pep8-naming";
> -  version = "0.14.1";
> +  version = "0.15.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
