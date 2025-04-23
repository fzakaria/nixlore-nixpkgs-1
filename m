From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update reference to Hydra-built architectures
Date: Wed, 23 Apr 2025 13:57:44 +0000
Message-ID: <364826.rc2056123887@nixpkgs.nixlore.dev>
In-Reply-To: <364826.rc2052545322@nixpkgs.nixlore.dev>
References: <364826@nixpkgs.nixlore.dev> <364826.rc2052545322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364826#discussion_r2056123887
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
> +`x86_64-linux`, `i686-linux`, `x86_64-darwin` and `aarch64-darwin`.

I have updated the pull request accordingly. Many thanks @wolfgangwalther for the in depth research.
