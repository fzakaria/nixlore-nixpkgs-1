From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init types.setWith
Date: Thu, 19 Jun 2025 13:00:13 +0000
Message-ID: <413162.rc2156972037@nixpkgs.nixlore.dev>
In-Reply-To: <413162.patch.f4094839d357@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev> <413162.patch.f4094839d357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162#discussion_r2156972037
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -451,6 +451,53 @@ Composed types are types that take a type as parameter. `listOf
> 
>        Displays the option as `foo.<id>` in the manual.
> 
> +`types.setWith` { *`elemType`*, *`toKey`* }
> +
> +:   A list of elements where all the elements are of *`elemType`* type.

```suggestion
:   A set of elements (represented as a list) where all the elements are of *`elemType`* type.
```

Something like this
