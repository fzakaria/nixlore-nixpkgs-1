From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Thu, 04 Apr 2024 14:14:36 +0000
Message-ID: <299986.rc1551772774@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.335a0a4e2291@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.335a0a4e2291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1551772774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -328,15 +328,23 @@ rec {
> [...]
> -        * Example:
> -        *   (ints.between 0 100).check (-1)
> -        *   => false
> -        *   (ints.between 0 100).check (101)
> -        *   => false
> -        *   (ints.between 0 0).check 0
> -        *   => true
> +        /**

```suggestion
        # TODO: Deduplicate with docs in nixos/doc/manual/development/option-types.section.md
        /**
```
