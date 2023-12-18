From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Mon, 18 Dec 2023 09:36:59 +0000
Message-ID: <273935.rc1429789939@nixpkgs.nixlore.dev>
In-Reply-To: <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev> <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#discussion_r1429789939
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/meta-types.nix b/pkgs/stdenv/generic/meta-types.nix
> @@ -0,0 +1,72 @@
> +{ lib }:
> +# A simple & fast type checker for checking meta attributes

```suggestion
# Simple type checks
# TODO: add a method to the module system types
#       see https://github.com/NixOS/nixpkgs/pull/273935#issuecomment-1854173100
```
