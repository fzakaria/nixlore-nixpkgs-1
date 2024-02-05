From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.orjson: 3.9.10 -> 3.9.13
Date: Mon, 05 Feb 2024 01:50:04 +0000
Message-ID: <286388.rc1477561192@nixpkgs.nixlore.dev>
In-Reply-To: <286388.patch.4f7333b0aefc@nixpkgs.nixlore.dev>
References: <286388@nixpkgs.nixlore.dev> <286388.patch.4f7333b0aefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286388#discussion_r1477561192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "orjson";
> -  version = "3.9.10";
> +  version = "3.9.13";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
