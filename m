From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Sun, 01 Dec 2024 09:44:41 +0000
Message-ID: <357681.rc1864802557@nixpkgs.nixlore.dev>
In-Reply-To: <357681.patch.8ba40fdd4fae@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev> <357681.patch.8ba40fdd4fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#discussion_r1864802557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -316,6 +316,40 @@ in {
> [...]
> +    `maybeValue`
> +
> +    : 2\. Function argument
> +
> +
> +    # Examples
> +    :::{.example}
> +    ## `lib.trivial.either` usage example

```suggestion
    ## `lib.trivial.defaultTo` usage example
```
