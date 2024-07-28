From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 20:23:37 +0000
Message-ID: <326383.rc1694318404@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694318404
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +
> +echo @unchanged@
> +/nix/store/566f5isbvw014h7knmzmxa5l6hshx43k-hello-2.12.1/bin/hello --greeting goodbye
> +```
> +
> +## `pkgs.substituteAllFiles` {#pkgs-substituteallfiles}
> +
> +Like `pkgs.substituteAll`, `pkgs.substituteAllFiles` is a wrapper around [the `substituteAll`

Do i need to read substituteAll first ?
Would be nice if documentation arcticles are atomic.
```suggestion
`pkgs.substituteAllFiles` is a wrapper around [the `substituteAll`
```
