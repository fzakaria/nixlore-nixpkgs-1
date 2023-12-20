From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 20 Dec 2023 18:53:58 +0000
Message-ID: <273935.rc1433074608@nixpkgs.nixlore.dev>
In-Reply-To: <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev> <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#discussion_r1433074608
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
> @@ -0,0 +1,74 @@
> +{ lib }:
> +# Simple type checks
> +# TODO: add a method to the module system types
> +#       see https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100

```suggestion
{ lib }:
# Simple internal type checks for meta.
# This file is not a stable interface and may be changed arbitrarily.
#
# TODO: add a method to the module system types
#       see https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100
```
