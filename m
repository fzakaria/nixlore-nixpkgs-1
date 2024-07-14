From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 14 Jul 2024 22:39:59 +0000
Message-ID: <326383.rc1677217898@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1677007698@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1677007698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1677217898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,85 @@
> [...]
> +    "--replace"
> +    "@foo@"
> +    "${foopkg}/bin/foo"
> +  ];
> +}
> +```
> +
> +## `pkgs.substituteAll` {#pkgs-substituteall}

Maybe it should be restated in the affirmative form? Easier to read, especially for nonnative speakers.

```
As this uses the `substituteAll` function, its limitations also apply here,
meaning that variables that you want to replace must:

- start with a lowercase letter
- only contain alphanumeric characters or `_`
```
