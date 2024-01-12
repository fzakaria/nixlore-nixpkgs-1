From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Fri, 12 Jan 2024 21:51:52 +0000
Message-ID: <277534.rc1450957044@nixpkgs.nixlore.dev>
In-Reply-To: <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1450957044
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -84,37 +175,265 @@ writeTextFile {
> [...]
> +
> +: the name used in the Nix store path.
> +
> +`text`
> +
> +: will be the contents of the file.
> +
> +The store path will include the the name, and it will be a file. Any path separators and shell-reserved elements in the name are escaped to create the store path identifier.

What is meant by "it will be a file" in "The store path will include the name, and it will be a file."?

Edit, reading further examples like this down below, I guess I understand that this is trying to communicate: the `outPath` of the derivation is a file. (vs. the `outPath` is a directory).

Not sure if there's a clearer way to say this, because for some reason, it was confusing to me initially. Just an FYI; not important.
