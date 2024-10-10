From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.h5netcdf: 1.3.0 -> 1.4.0
Date: Thu, 10 Oct 2024 23:15:48 +0000
Message-ID: <347137.rc1796206984@nixpkgs.nixlore.dev>
In-Reply-To: <347137.patch.4244afa4f632@nixpkgs.nixlore.dev>
References: <347137@nixpkgs.nixlore.dev> <347137.patch.4244afa4f632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347137#discussion_r1796206984
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "h5netcdf";
> -  version = "1.3.0";
> +  version = "1.4.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.9";
```
