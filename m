From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Sun, 03 Mar 2024 06:06:54 +0000
Message-ID: <292310.rc1510180297@nixpkgs.nixlore.dev>
In-Reply-To: <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1510180297
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +
> +    # Type
> +
> +    ```
> +    assertMsg :: Bool -> String -> Bool
> +    ```
> +
> +    # Arguments

```suggestion
    # Inputs
```

I've been using "Inputs" for the other functions outside `lib`, so to keep things consistent I'm suggesting we keep using that. Not a strong opinion, so if you provide any good point to use "Arguments" instead of "Inputs", I'll very likely agree on the change :)
(applies to other functions too)
