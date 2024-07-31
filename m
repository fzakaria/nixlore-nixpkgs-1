From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Wed, 31 Jul 2024 15:37:43 +0000
Message-ID: <326383.rc1698727229@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1698727229
X-GitHub-Login: fricklerhandwerk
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

As mentioned by @hsjobeki, don't expect prior knowledge or any particular order of presentation (it's still planned to break the manual into pages, things like "prior" or "above" won't make sense there). We can assume most readers will end up right here through some link. Just link to related information directly, using a self-explanatory link text.
