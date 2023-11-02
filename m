From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Thu, 02 Nov 2023 08:55:42 +0000
Message-ID: <264450.rc1379776258@nixpkgs.nixlore.dev>
In-Reply-To: <264450.rc1377916517@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.rc1377916517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1379776258
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -114,3 +119,75 @@ pear
> [...]
> +:::{.example #an-attribute-set-example}
> +# An attribute set example
> +
> +You can add text before
> +
> +    ```nix
> +    { a = 1; b = 2;}
> +    ```

This breaks the rendering on Github: https://github.com/NixOS/nixpkgs/pull/264450/commits/c9e40048554fd59e0a3a5af8939dfd85a8a03744
