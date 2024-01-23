From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.heudiconv: 1.0.0 -> 1.0.1
Date: Tue, 23 Jan 2024 08:34:46 +0000
Message-ID: <283066.rc1462905123@nixpkgs.nixlore.dev>
In-Reply-To: <283066.patch.933958493635@nixpkgs.nixlore.dev>
References: <283066@nixpkgs.nixlore.dev> <283066.patch.933958493635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283066#discussion_r1462905123
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
> @@ -19,14 +19,14 @@
>  
>  buildPythonPackage rec {
>    pname = "heudiconv";
> -  version = "1.0.0";
> +  version = "1.0.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
