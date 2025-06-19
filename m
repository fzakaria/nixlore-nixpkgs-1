From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: init types.setWith
Date: Thu, 19 Jun 2025 12:44:52 +0000
Message-ID: <413162.rc2156939831@nixpkgs.nixlore.dev>
In-Reply-To: <413162.patch.1434636117d0@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev> <413162.patch.1434636117d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162#discussion_r2156939831
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -737,6 +737,118 @@ let
> [...]
> +                      ) def.value.value
> +                  ) defs
> +                )
> +              );
> +
> +              definitionsByKey = zipAttrsWith (n: vs: vs) (
> +                concatLists (
> +                  lib.imap1 (

```suggestion
                  imap1 (
```

Import all symbols from the top
