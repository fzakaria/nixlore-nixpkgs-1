From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Tue, 08 Oct 2024 23:06:29 +0000
Message-ID: <344216.rc1792602186@nixpkgs.nixlore.dev>
In-Reply-To: <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.patch.d504a1e68085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1792602186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -399,6 +399,22 @@ Composed types are types that take a type as parameter. `listOf
>      returned instead for the same `mkIf false` definition.
>      :::
>  
> +`types.attrsWith` *`attrs`*
> +
> +:   An attribute set of where all the values are of *`attrs.elemType`* type.

The listing for `attrs.elemType` is missing :)
