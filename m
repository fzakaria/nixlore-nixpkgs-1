From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 06:18:07 +0000
Message-ID: <297654.rc1545557296@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545557296
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -17,28 +13,90 @@ The differences are explained in this list:
> [...]
> +5. Trust on first use: set the hash to one of
> +
> +   - `""`
> +   - `lib.fakeHash`
> +   - `lib.fakeSha256`
> +   - `lib.fakeSha512`
> +
> +   in the package recipe, attempt to build, and extract the correct hash from error messages.

```suggestion
   Once you attempt to build, error messages with the calculated hashes will show up, which you then replace in the recipe.
```
