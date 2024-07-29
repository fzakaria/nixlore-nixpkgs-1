From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Mon, 29 Jul 2024 10:33:55 +0000
Message-ID: <326383.rc1694988599@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694316598@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694316598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694988599
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +}
> +```
> +
> +## `pkgs.substituteAll` {#pkgs-substituteall}
> +
> +`pkgs.substituteAll` is a wrapper around [the `substituteAll` function](#fun-substituteAll) provided
> +by the stdenv. It substitutes all instances of `@varName@` in `src` with the value of environment
> +variable `varName`. As this uses the `substituteAll` function, its limitations also apply here,

> would a link to the existing function be your preference

That one i think.

Limitations see [link](...)
