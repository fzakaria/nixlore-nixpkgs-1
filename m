From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 08:58:09 +0000
Message-ID: <333262.rc1711088470@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710323606@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710323606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711088470
X-GitHub-Login: nicoonoclaste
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

If you mean having the opening sentence start with a verb, like “generate a derivation which [...]” that doesn't seem to be a convention used by the nixpkgs manual?

At least it isn't used in this chapter (prior to my commits) nor in the fetchers one.
