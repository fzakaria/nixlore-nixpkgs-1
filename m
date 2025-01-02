From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Thu, 02 Jan 2025 19:07:35 +0000
Message-ID: <369776.rc1901180322@nixpkgs.nixlore.dev>
In-Reply-To: <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1901180322
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -52,10 +52,101 @@ let
> [...]
> -     topological sort of the depstrings. */
> -
> +  /**
> +    Topologically sort a collection of dependent strings.
> +    Only depstrings listed in `arg` and their dependencies will be included in the result.
> +
> +    ::: {.note}
> +    Doesn't formally fulfill the topological sort definition, but it's good enough for our purpose in nixpkgs.

```suggestion
    This function doesn't formally fulfill the definition of topological sorting, but it's good enough for our purposes in Nixpkgs.
```
