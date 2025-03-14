From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tappy: 3.1 -> 3.2.1
Date: Fri, 14 Mar 2025 07:56:09 +0000
Message-ID: <386142.rc1995045356@nixpkgs.nixlore.dev>
In-Reply-To: <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
References: <386142@nixpkgs.nixlore.dev> <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386142#discussion_r1995045356
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
> @@ -3,26 +3,27 @@
> [...]
>    more-itertools,
>    pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "tap.py";
> -  version = "3.1";
> +  version = "3.2.1";

```suggestion
  inherit version;
```
