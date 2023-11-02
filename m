From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update manuals bespoke syntax
Date: Thu, 02 Nov 2023 10:53:26 +0000
Message-ID: <264450.rc1379923520@nixpkgs.nixlore.dev>
In-Reply-To: <264450.rc1377916517@nixpkgs.nixlore.dev>
References: <264450@nixpkgs.nixlore.dev> <264450.rc1377916517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264450#discussion_r1379923520
X-GitHub-Login: fricklerhandwerk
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

Ah you need four (strictly more than three) backticks in the surrounding code block!
