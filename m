From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 18 Aug 2024 13:05:20 +0000
Message-ID: <326383.rc1720973013@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1698727229@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1698727229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1720973013
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,97 @@
> [...]
> +
> +`pkgs.substituteAllFiles` replaces `@varName@` with the value of the environment
> +variable `varName`. It expects `src` to be a directory and requires a `files`
> +argument that specifies which files will be subject to replacements; only these
> +files will be placed in `$out`.
> +
> +As it also uses the `substituteAll` function, it is subject to the same limitations on environment
> +variables as discussed in [pkgs.substituteAll](#pkgs-substituteall).

The highlighted portion is indeed a link and the words `prior` and `above` don't appear in this file at all -- was this just a general admonition? Sorry if I'm missing your suggestion here.
