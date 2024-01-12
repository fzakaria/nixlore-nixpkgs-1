From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Fri, 12 Jan 2024 21:54:50 +0000
Message-ID: <277534.rc1450959283@nixpkgs.nixlore.dev>
In-Reply-To: <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.patch.b22ec91243c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1450959283
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -84,37 +175,265 @@ writeTextFile {
> [...]
> +
> +: the destination within the Nix store path under which to create the file.
> +
> +`text`
> +
> +: the contents of the file.
> +
> +The store path will be a directory. The Nix store identifier will be generated based on various elements of the path.

Is the second sentence here necessary? "The Nix store identifier will be generated based on various elements of the path."
