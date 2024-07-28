From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 22:45:05 +0000
Message-ID: <326383.rc1694351671@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694316598@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694316598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694351671
X-GitHub-Login: eclairevoyant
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

Shall we link to that section then? If we're assuming that no other section was read prior, I'd rather not exclude mention of limitations.
