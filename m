From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 11:30:30 +0000
Message-ID: <333262.rc1711298609@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710323606@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710323606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711298609
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -24,11 +41,44 @@ By default `runCommand` runs in a stdenv with no compiler environment, whereas [
> [...]
> +
> +
> +## `runCommand` and `runCommandCC` {#trivial-builder-runCommand}
> +
> +`runCommand :: String -> AttrSet -> String -> Derivation`
> +`runCommandCC :: String -> AttrSet -> String -> Derivation`
> +
> +`runCommand name derivationArgs buildCommand` is a derivation which runs the specified `buildCommand`

```suggestion
The function `runCommand` returns a derivation which runs the specified `buildCommand` when beeing built.
```
