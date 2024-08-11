From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Sun, 11 Aug 2024 15:05:14 +0000
Message-ID: <333262.rc1713004954@nixpkgs.nixlore.dev>
In-Reply-To: <333262.patch.9e5d56e8c64e@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.patch.9e5d56e8c64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1713004954
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,32 +3,118 @@
> [...]
> +## `runCommandWith` {#trivial-builder-runCommandWith}
>  
> -The result of `runCommand name drvAttrs buildCommand` is a derivation that is built by running the specified shell commands.
> +The function `runCommand` returns a derivation built using the specified command(s), in a specified environment.
>  
> -By default `runCommand` runs in a stdenv with no compiler environment, whereas [`runCommandCC`](#trivial-builder-runCommandCC) uses the default stdenv, `pkgs.stdenv`.
> +It is a generalized version of `runCommand*`, whose behaviour is controlled via a single attribute set passed
> +as the first argument, and allows specifying `stdenv` freely.

```suggestion
as the first argument, and allows specifying `stdenv` freely.

The following `runCommand*` variants exist: 
- [runCommand](#trivial-builder-runCommand})
- (provide cross references here)
- ...
```
