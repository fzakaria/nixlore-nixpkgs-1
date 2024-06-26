From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: improve lib.options reference documentation
Date: Wed, 26 Jun 2024 20:14:41 +0000
Message-ID: <316862.rc1655461914@nixpkgs.nixlore.dev>
In-Reply-To: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev> <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862#discussion_r1655461914
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -45,158 +47,262 @@ let
> [...]
>    isOption = lib.isType "option";
>  
> -  /* Creates an Option attribute set. mkOption accepts an attribute set with the following keys:
> +  /**
> +    Creates an Option attribute set. mkOption accepts an attribute set with the following keys:
> +
> +    All keys default to `null` when not given.
> +

That's more of an implementation detail, I'd leave it out
```suggestion
```

All of these options do effectively have a default in the module system though, it would be good to document that instead.
