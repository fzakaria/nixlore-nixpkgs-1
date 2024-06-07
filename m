From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 07 Jun 2024 20:14:09 +0000
Message-ID: <315909.rc1631647050@nixpkgs.nixlore.dev>
In-Reply-To: <315909.patch.03aaabda293a@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.patch.03aaabda293a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1631647050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -0,0 +1,280 @@
> [...]
> +
> +::: {.note}
> +Since `passthru` is meant for values that are useful outside the derivation (e.g. in other derivations), it has no strict schema.
> +:::
> +
> +
> +
> +## Common passthru-attributes {#sec-common-passthru-attributes}

With the [new convention](https://github.com/NixOS/nixpkgs/pull/245243), I think this entire section should go into `pkgs/README.md` instead, because it's only useful to Nixpkgs contributors. Though one could also argue that the attributes are _exposed_ to users, so they could use it, but that's really not the intention behind these.

And it seems like this would combine well with https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-tests. I never got around to doing this in the original PR, but it would be great to continue going that route!
