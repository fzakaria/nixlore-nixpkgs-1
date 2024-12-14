From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update reference to Hydra-built architectures
Date: Sat, 14 Dec 2024 10:30:14 +0000
Message-ID: <364826.rc1885018208@nixpkgs.nixlore.dev>
In-Reply-To: <364826.rc1883480692@nixpkgs.nixlore.dev>
References: <364826@nixpkgs.nixlore.dev> <364826.rc1883480692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364826#discussion_r1885018208
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
> @@ -42,7 +42,7 @@ shows the status of tests for the `nixpkgs-unstable` channel.
>  
>  The tests are conducted by a cluster called [Hydra](https://nixos.org/hydra/),
>  which also builds binary packages from the Nix expressions in Nixpkgs for
> -`x86_64-linux`, `i686-linux` and `x86_64-darwin`.
> +`x86_64-linux`, `i686-linux` and `aarch64-darwin`.

It is entirely possible I misunderstand the docs (wouldn't be the first time).

How do you read this paragraph in context?

I read it as: these are the platforms for which we build and cache pkgsCross packages. (Maybe only some)
