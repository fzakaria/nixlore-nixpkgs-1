From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.atpublic: 4.1.0 -> 5.0
Date: Mon, 29 Jul 2024 22:09:33 +0000
Message-ID: <330921.rc1696022978@nixpkgs.nixlore.dev>
In-Reply-To: <330921.patch.c80e660d6a71@nixpkgs.nixlore.dev>
References: <330921@nixpkgs.nixlore.dev> <330921.patch.c80e660d6a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330921#discussion_r1696022978
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
> @@ -1,47 +1,38 @@
> [...]
> -  typing-extensions,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "atpublic";
> -  version = "4.1.0";
> +  version = "5.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
