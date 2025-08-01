From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 10:48:21 +0000
Message-ID: <405317.rc2247665506@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247665506
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +
> +    Naturally, definitions are only transferred if the option is defined.
> +    Supplying a non-option value is also silently ignored, which is useful for
> +    referencing options which may not exist.
> +
> +    :::{.note}
> +
> +    This is different than taking the value of the option and using it

I'm not a native speaker, but I think _than_ is for comparatives, which this is not; not in a grammatical sense.

```suggestion
    This is different from taking the value of the option and using it
```
