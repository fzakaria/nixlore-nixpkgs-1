From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate lib.trivial to use doc-comments
Date: Wed, 20 Mar 2024 01:15:38 +0000
Message-ID: <297270.rc1531413923@nixpkgs.nixlore.dev>
In-Reply-To: <297270.patch.79c438e65a6f@nixpkgs.nixlore.dev>
References: <297270@nixpkgs.nixlore.dev> <297270.patch.79c438e65a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297270#discussion_r1531413923
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -329,36 +645,70 @@ in {
> [...]
>      like `builtins.trace`, but requires a string message and formats it as a
>      warning, including the `warning: ` prefix.
>  
>      To get a call stack trace and abort evaluation, set the environment variable
>      `NIX_ABORT_ON_WARN=true` and set the Nix options `--option pure-eval false --show-trace`
>  
> -    Type: string -> a -> a
> +    # Type

```suggestion
    # Inputs

    `msg`

    : Warning message to print.

    `val`

    : Value to return as-is.

    # Type
```
