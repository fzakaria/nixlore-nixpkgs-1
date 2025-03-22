From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update reference to Hydra-built architectures
Date: Sat, 22 Mar 2025 11:22:23 +0000
Message-ID: <364826.rc2008751174@nixpkgs.nixlore.dev>
In-Reply-To: <364826.rc1883480692@nixpkgs.nixlore.dev>
References: <364826@nixpkgs.nixlore.dev> <364826.rc1883480692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364826#discussion_r2008751174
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

```suggestion
`x86_64-linux`, `i686-linux`, `x86_64-darwin` and `aarch64-darwin`.
```
