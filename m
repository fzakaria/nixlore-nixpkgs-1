From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:25:23 +0000
Message-ID: <297654.rc1545558620@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545558620
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -17,28 +13,90 @@ The differences are explained in this list:
> [...]
> +   See [][#sec-pkgs-fetchers-secure-hashes] for details.
> +   :::
> +
> +   This is last resort method when reconstructing source URL is non-trivial and `nix-prefetch-url -A` isn’t applicable.
> +
> +:::{.example #ex-fetchers-update-fod-hash}
> +
> +# Update source hash with "trust on first use"

```suggestion
# Update source hash with the fake hash method
```
