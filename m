From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 10:09:16 +0000
Message-ID: <297654.rc1545594552@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545594552
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1,66 +1,159 @@
> [...]
> +5. []{#sec-pkgs-fetchers-updating-source-hashes-fakehash-method} In your package recipe, set the hash to one of
> +
> +   - `""`
> +   - `lib.fakeHash`
> +   - `lib.fakeSha256`
> +   - `lib.fakeSha512`
> +
> +   Once you attempt to build, error messages with the calculated hashes will show up, which you then replace in the recipe.

```suggestion
   Attempt to build, extract the calculated hashes from error messages, and put them into the recipe.
```

The object of that sentence was ambiguous
