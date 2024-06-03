From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Mon, 03 Jun 2024 11:05:38 +0000
Message-ID: <316862.rc1624233727@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1624233727
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
> +  /**
> +    Creates an Option attribute set. mkOption accepts an attribute set with the following keys:
> +
> +    All keys default to `null` when not given.
> +
> +    # Inputs
> +
> +    Structured function argument

This looks like it's trying to say something complicated, so my mind went to function-valued argument instead.

```suggestion
    Structured attribute set
```
