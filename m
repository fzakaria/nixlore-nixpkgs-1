From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:08:53 +0000
Message-ID: <316862.rc1624237396@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624237396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
> +    Creates an Option attribute set. mkOption accepts an attribute set with the following keys:
> +
> +    All keys default to `null` when not given.
> +
> +    # Inputs
> +
> +    Structured function argument
> +    : Attribute set containing the following attributes.

This is incorrect. It does not need to contain any attributes.

```suggestion
    : Attribute set containing none or some of the following attributes.
```
