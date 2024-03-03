From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Sun, 03 Mar 2024 06:05:05 +0000
Message-ID: <292310.rc1510179869@nixpkgs.nixlore.dev>
In-Reply-To: <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1510179869
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +  /**
> +    Throw if pred is false, else return pred.
> +    Intended to be used to augment asserts with helpful error messages.
>  
> -     Example:
> -       assertMsg false "nope"
> -       stderr> error: nope
> +    # Example

```suggestion
    # Examples
```

Can you move examples to be the last header for each function? Since examples can get kinda long, it's better to keep the rest of the information closer.
(applies to other functions too)
