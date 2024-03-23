From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sat, 23 Mar 2024 00:50:57 +0000
Message-ID: <297654.rc1536470662@nixpkgs.nixlore.dev>
In-Reply-To: <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.patch.defeadfac852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1536470662
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -23,66 +26,444 @@ The following table shows an overview of the differences:
> [...]
> +  :::{.note}
> +  Either `url` or `urls` must be specified, but not both.
> +  :::
> +
> +  _Default value:_ `[]`.
> +
> +`hash` (String; _optional_)
> +: Hash of the derivation output of `fetchurl` in the format expected by Nix.

"the format expected by nix" is called an [SRI hash](https://www.w3.org/TR/SRI/#the-integrity-attribute)
