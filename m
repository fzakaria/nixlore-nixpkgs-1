From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pandoc-include: 1.2.1 -> 1.3.0
Date: Sun, 11 Feb 2024 00:29:19 +0000
Message-ID: <287875.rc1485386161@nixpkgs.nixlore.dev>
In-Reply-To: <287875.patch.8ad07fdd3e58@nixpkgs.nixlore.dev>
References: <287875@nixpkgs.nixlore.dev> <287875.patch.8ad07fdd3e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287875#discussion_r1485386161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
> @@ -3,34 +3,35 @@
> [...]
>  , setuptools
>  }:
>  
>  buildPythonApplication rec {
>    pname = "pandoc-include";
> -  version = "1.2.1";
> +  version = "1.3.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
