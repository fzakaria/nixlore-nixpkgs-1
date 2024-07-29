From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Mon, 29 Jul 2024 10:44:06 +0000
Message-ID: <326383.rc1695000304@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1695000304
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,99 @@
> [...]
> +
> +`pkgs.substituteAllFiles` replaces `@varName@` with the value of the environment
> +variable `varName`, however it expects `src` to be a directory and requires a
> +`files` argument that specifies which files will be subject to replacements;
> +only these files will be placed in `$out`.
> +
> +As it also uses the `substituteAll` function, it is subject to the same limitations on environment
> +variables as discussed above in [pkgs.substituteAll](#pkgs-substituteall).

We might change the structure anytime. This could be on a subpage or somewhere else entirely
```suggestion
variables as discussed in [pkgs.substituteAll](#pkgs-substituteall).
```
