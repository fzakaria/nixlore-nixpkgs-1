From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachecontrol: 0.14.2 -> 0.14.3
Date: Sat, 03 May 2025 17:25:06 +0000
Message-ID: <403931.rc2072433965@nixpkgs.nixlore.dev>
In-Reply-To: <403931.patch.bc4da83c8d3d@nixpkgs.nixlore.dev>
References: <403931@nixpkgs.nixlore.dev> <403931.patch.bc4da83c8d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403931#discussion_r2072433965
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "cachecontrol";
> -  version = "0.14.2";
> +  version = "0.14.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
