From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memray: 1.11.0 -> 1.13.4
Date: Mon, 29 Jul 2024 11:08:02 +0000
Message-ID: <330489.rc1695028599@nixpkgs.nixlore.dev>
In-Reply-To: <330489.rc1694770129@nixpkgs.nixlore.dev>
References: <330489@nixpkgs.nixlore.dev> <330489.rc1694770129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330489#discussion_r1695028599
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/memray/default.nix b/pkgs/development/tools/memray/default.nix
> @@ -3,19 +3,20 @@
> [...]
>  , pkg-config
> -, python3
> +, elfutils
> +, python311Packages
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python311Packages.buildPythonApplication rec {

```
error: tree-sitter0_21-0.21.3 not supported for interpreter python3.12
```
