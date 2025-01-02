From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Thu, 02 Jan 2025 19:17:41 +0000
Message-ID: <369776.rc1901187265@nixpkgs.nixlore.dev>
In-Reply-To: <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1901187265
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -52,10 +52,101 @@ let
> [...]
> +      A depstring is itself an attribute set with the following attributes:
> +      - `deps` (list of strings)
> +      - `text` (string)
> +      A depstring can be a simple string if it has no dependencies.
> +
> +    `arg` (list of strings)
> +
> +    : Determines which items to include in the result.

```suggestion
    : Keys for which the values in the dependency closure will be included in the result.
```
