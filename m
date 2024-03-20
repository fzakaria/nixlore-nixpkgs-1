From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate lib.trivial to use doc-comments
Date: Wed, 20 Mar 2024 01:07:07 +0000
Message-ID: <297270.rc1531407113@nixpkgs.nixlore.dev>
In-Reply-To: <297270.patch.79c438e65a6f@nixpkgs.nixlore.dev>
References: <297270@nixpkgs.nixlore.dev> <297270.patch.79c438e65a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297270#discussion_r1531407113
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -16,59 +16,104 @@ in {
> [...]
> -    # Value to ignore
>      y: x;
>  
> -  /* Pipes a value through a list of functions, left to right.
> +  /**
> +    Pipes a value through a list of functions, left to right.
> +
> +    # Type

```suggestion
    # Inputs

    `value`

    : Value to start piping.

    `fns`

    : List of functions to apply sequentially.

    # Type
```
