From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update reference to Hydra-built architectures
Date: Tue, 22 Apr 2025 20:06:22 +0000
Message-ID: <364826.rc2054777787@nixpkgs.nixlore.dev>
In-Reply-To: <364826.rc2052545322@nixpkgs.nixlore.dev>
References: <364826@nixpkgs.nixlore.dev> <364826.rc2052545322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364826#discussion_r2054777787
X-GitHub-Login: wolfgangwalther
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

I tracked i686 being downgraded from "full support" to "limited / bootstrap only" down to #27923, which was 8 years ago. i686 was only added one year earlier in 2bbae9696afac559506a2589ec3ea67ca982b8bd, so has been wrong for quite some time now.
