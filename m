From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 01:05:22 +0000
Message-ID: <412710.rc2196282385@nixpkgs.nixlore.dev>
In-Reply-To: <412710.patch.c0d1b27c519b@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.patch.c0d1b27c519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2196282385
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +        "--subpackage"
> +        "web"
> +      ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "a lightweight way to check for container image updates. written in Rust";

This is not how we do `meta.description`.

From <https://github.com/NixOS/nixpkgs/blob/9406167f19eb952905fc4bf73680f644503f5581/pkgs/README.md#meta-attributes>:

> * `meta.description` must:
>   * Be short, just one sentence.
>   * Be capitalized.
>   * Not start with the definite or an indefinite article.
>   * Not start with the package name.
>     * More generally, it should not refer to the package name.
>   * Not end with a period (or any punctuation for that matter).
>   * Provide factual information.
>     * Avoid subjective language.
