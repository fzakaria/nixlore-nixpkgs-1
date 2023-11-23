From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Thu, 23 Nov 2023 18:19:01 +0000
Message-ID: <268871.rc1403652800@nixpkgs.nixlore.dev>
In-Reply-To: <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev> <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#discussion_r1403652800
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -606,3 +601,98 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +  or [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl') instead.
> +- [`lib.attrsets.foldlAttrs`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.attrsets.foldlAttrs)
> +  now always evaluates the initial accumulator argument first.
> +
> +Module system:
> +- `lib.types.string` is now fully deprecated and gives a warning when used.
> +- Now that the internal NixOS transition to Markdown documentation is complete,
> +  `lib.options.literalDocBook` is has been removed after deprecation in 22.11.

```suggestion
  `lib.options.literalDocBook` has been removed after deprecation in 22.11.
```
