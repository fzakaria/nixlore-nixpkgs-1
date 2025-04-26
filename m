From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ipython: 9.0.2 -> 9.2.0
Date: Sat, 26 Apr 2025 11:18:56 +0000
Message-ID: <401977.rc2061263621@nixpkgs.nixlore.dev>
In-Reply-To: <401977.patch.b1c6aaf870d1@nixpkgs.nixlore.dev>
References: <401977@nixpkgs.nixlore.dev> <401977.patch.b1c6aaf870d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401977#discussion_r2061263621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
> @@ -44,42 +36,30 @@
>  
>  buildPythonPackage rec {
>    pname = "ipython";
> -  version = "9.0.2";
> +  version = "9.2.0";
>    pyproject = true;
>    disabled = pythonOlder "3.10";

```suggestion
```
