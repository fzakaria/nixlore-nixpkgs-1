From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.fileset.toList: init
Date: Mon, 26 Feb 2024 17:42:39 +0000
Message-ID: <288677.rc1503054885@nixpkgs.nixlore.dev>
In-Reply-To: <288677.patch.e3a6e3803378@nixpkgs.nixlore.dev>
References: <288677@nixpkgs.nixlore.dev> <288677.patch.e3a6e3803378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288677#discussion_r1503054885
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -412,6 +417,38 @@ in {
> [...]
> +    Thus it is recommended to call `toList` on file sets created using the combinators,
> +    instead of doing list processing on the result of `toList`.
> +    :::
> +
> +    The resulting list of files can be turned back into a file set using [`lib.fileset.unions`](#function-library-lib.fileset.unions).
> +
> +    Type:
> +      toList :: FileSet -> [ Path ]

Feel free to ignore.

```suggestion
      lib.fileset.toList :: FileSet -> [ Path ]
```
