From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.lists migrate to doc-comments
Date: Wed, 13 Mar 2024 02:07:21 +0000
Message-ID: <294257.rc1522380759@nixpkgs.nixlore.dev>
In-Reply-To: <294257.patch.3f83246d2769@nixpkgs.nixlore.dev>
References: <294257@nixpkgs.nixlore.dev> <294257.patch.3f83246d2769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294257#discussion_r1522380759
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -406,50 +842,113 @@ rec {
> [...]
> +  */
> +  partition = builtins.partition;
> +
> +  /**
> +    Splits the elements of a list into many lists, using the return value of a predicate.
> +        Predicate should return a string which becomes keys of attrset `groupBy` returns.
> +
> +        `groupBy'` allows to customise the combining function and initial value

Too much indentation added to subsequent lines - this causes text to be rendered as if it were code.
