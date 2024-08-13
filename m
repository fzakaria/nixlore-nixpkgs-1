From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Tue, 13 Aug 2024 23:45:03 +0000
Message-ID: <333262.rc1716108694@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1711706700@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1711706700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1716108694
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -3,32 +3,118 @@
> [...]
> +`stdenv` (Derivation)
> +:   The [standard environment](#chap-stdenv) to use, defaulting to `pkgs.stdenv`
> +
> +`derivationArgs` (Attribute set)
> +:   Additional arguments for [`mkDerivation`](#sec-using-stdenv).
> +
> +
> +`buildCommand` (String)

I think your choice to do it like this is just fine. The word positional comes to mind.
