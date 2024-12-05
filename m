From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wheel: 0.44.0 -> 0.45.1, fix poetry2nix
Date: Thu, 05 Dec 2024 02:00:25 +0000
Message-ID: <361930.rc1870508917@nixpkgs.nixlore.dev>
In-Reply-To: <361930.patch.570e12a5d59a@nixpkgs.nixlore.dev>
References: <361930@nixpkgs.nixlore.dev> <361930.patch.570e12a5d59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361930#discussion_r1870508917
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "wheel";
> -  version = "0.44.0";
> +  version = "0.45.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
