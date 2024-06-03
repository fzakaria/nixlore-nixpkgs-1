From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:15:18 +0000
Message-ID: <316862.rc1624244768@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624244768
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -220,16 +326,28 @@ rec {
> [...]
> -     without having to implement similar features as long as the
> -     values of the options are not accessed. */
> +
> +    # Inputs
> +
> +    `attrs`
> +
> +    : 1\. Function argument

What is `1\.` for?
Why are we repeating `attrs`, which is just an implementation detail, and not actually referenced in the documentation?

```suggestion
    : Attribute set whose attributes override the argument to `mkOption`.
```
