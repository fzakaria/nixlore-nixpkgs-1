From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 04 Apr 2024 10:11:25 +0000
Message-ID: <284551.rc1551389628@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540200297@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540200297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1551389628
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -279,6 +282,85 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
> [...]
> +
> +If the built-in Nix value types provide enough distinction, you simplify your syntax with a [union type](#sec-option-types-unions) instead.
> +
> +`types.attrTag` *`{ attr1 = t1; attr2 = t2; ... }`*
> +
> +:   An attribute set containing one attribute, whose name must be picked from
> +    the attribute set (`attr1`, etc) and whose value must be of the accompanying
> +    type.

Done in https://github.com/NixOS/nixpkgs/pull/284551/commits/f354686536823a0bedb95abf13b090b961485bf9

I did write "at least a type" instead of "option", so that the introduction about sum _types_ remains general.
