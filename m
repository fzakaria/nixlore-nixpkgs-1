From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cssutils: 2.9.0 -> 2.10.1
Date: Sun, 31 Mar 2024 04:23:27 +0000
Message-ID: <300375.rc1545539983@nixpkgs.nixlore.dev>
In-Reply-To: <300375.patch.46f803e21b5d@nixpkgs.nixlore.dev>
References: <300375@nixpkgs.nixlore.dev> <300375.patch.46f803e21b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300375#discussion_r1545539983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cssutils/default.nix b/pkgs/development/python-modules/cssutils/default.nix
> @@ -16,15 +16,15 @@
> [...]
>  buildPythonPackage rec {
>    pname = "cssutils";
> -  version = "2.9.0";
> +  version = "2.10.1";
>  
>    disabled = pythonOlder "3.8";
>  
>    format = "pyproject";

```suggestion
  pyproject = true;
```
