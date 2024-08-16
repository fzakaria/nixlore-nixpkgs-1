From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Fri, 16 Aug 2024 09:10:07 +0000
Message-ID: <316688.rc1719577711@nixpkgs.nixlore.dev>
In-Reply-To: <316688.patch.27d7433a0a08@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev> <316688.patch.27d7433a0a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#discussion_r1719577711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -4,51 +4,66 @@
> [...]
>  }:
>  
>  buildPythonApplication rec {
>    pname = "gaphor";
> -  version = "2.8.2";
> -
> +  version = "2.26.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
