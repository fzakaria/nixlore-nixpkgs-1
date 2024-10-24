From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyfetch: 1.4.11 -> 1.99.0; use modern standards
Date: Thu, 24 Oct 2024 18:32:22 +0000
Message-ID: <350800.rc1815537199@nixpkgs.nixlore.dev>
In-Reply-To: <350800.patch.f625128f925e@nixpkgs.nixlore.dev>
References: <350800@nixpkgs.nixlore.dev> <350800.patch.f625128f925e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350800#discussion_r1815537199
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -1,21 +1,21 @@
> [...]
>  }:
> -
> -python3.pkgs.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "hyfetch";
> -  version = "1.4.11";
> +  version = "1.99.0";
>    format = "setuptools";

```suggestion
  pyproject = false;
```
https://github.com/NixOS/nixpkgs/issues/253154
