From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Thu, 02 Jan 2025 19:11:45 +0000
Message-ID: <369776.rc1901183283@nixpkgs.nixlore.dev>
In-Reply-To: <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1901183283
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -52,10 +52,101 @@ let
> [...]
>  
> -  /* !!! The interface of this function is kind of messed up, since
> -     it's way too overloaded and almost but not quite computes a
> -     topological sort of the depstrings. */
> -
> +  /**
> +    Topologically sort a collection of dependent strings.
> +    Only depstrings listed in `arg` and their dependencies will be included in the result.

```suggestion
    Only the values to keys listed in `arg` and their dependencies will be included in the result.
```
