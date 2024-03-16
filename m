From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Sat, 16 Mar 2024 04:48:16 +0000
Message-ID: <293901.rc1527091826@nixpkgs.nixlore.dev>
In-Reply-To: <293901.patch.a7b4ee2dbef4@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.patch.a7b4ee2dbef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1527091826
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -14,29 +14,73 @@
> [...]
> +    elem
> +    escape
> +    filter
> +    flatten
> +    foldl
> +    functionArgs  # Note: not the builtin; considers `__functor` in attrsets.
> +    generators
> +    gvariant

`generators` is not used :)

```suggestion
    gvariant
```

`gvariant` here is a bit out of place since it's a sublibrary with nested attributes, but I don't see a problem with it.
