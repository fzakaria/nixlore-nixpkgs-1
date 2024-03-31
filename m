From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:22:18 +0000
Message-ID: <297654.rc1545558274@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545558274
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -17,28 +13,90 @@ The differences are explained in this list:
> [...]
> +   in the package recipe, attempt to build, and extract the correct hash from error messages.
> +
> +   :::{.warning}
> +   You must use one of these four fake hashes and not some arbitrarily-chosen hash.
> +   See [][#sec-pkgs-fetchers-secure-hashes] for details.
> +   :::
> +
> +   This is last resort method when reconstructing source URL is non-trivial and `nix-prefetch-url -A` isn’t applicable.

```suggestion
```
