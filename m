From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.fileset.toList: init
Date: Mon, 26 Feb 2024 17:42:02 +0000
Message-ID: <288677.rc1503053826@nixpkgs.nixlore.dev>
In-Reply-To: <288677.patch.e3a6e3803378@nixpkgs.nixlore.dev>
References: <288677@nixpkgs.nixlore.dev> <288677.patch.e3a6e3803378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288677#discussion_r1503053826
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -412,6 +417,38 @@ in {
> [...]
>        };
>  
> +
> +  /*
> +    The list of file paths contained in the given file set.
> +
> +    :::{.note}
> +    This function evaluates the file set _strictly_.

It's not really a property of evaluation, but a property of this function.

```suggestion
    This function evaluates the whole file set.
```

```suggestion
    This function is strict in the entire file set.
```
