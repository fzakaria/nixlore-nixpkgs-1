From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Fri, 12 Jul 2024 19:44:48 +0000
Message-ID: <325357.rc1676387747@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668350336@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668350336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1676387747
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,949 @@
> [...]
> +    ```nix
> +    handle = {
> +      # Required
> +      name = "Category Name";
> +      description = ''
> +        Description of category
> +      '';
> +      relatedCategories = [ related01 related02 . . . ];

I think these will be parent categories, in the end; it might end up being a DAG not a forest.

I agree, though, that cutting the not-strictly-necessary stuff at first is often good, and adding the relation records will not become harder with time.
