From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Fri, 17 Nov 2023 18:54:17 +0000
Message-ID: <265789.rc1397743464@nixpkgs.nixlore.dev>
In-Reply-To: <265789.patch.a3c12b75e543@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.patch.a3c12b75e543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1397743464
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -4,47 +4,50 @@
> [...]
>  
>  with python3Packages;
>  
>  buildPythonApplication rec {
>    pname = "pynitrokey";
> -  version = "0.4.40";
> +  version = "0.4.41";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
