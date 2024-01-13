From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: improve documentation for trivial text writing functions
Date: Sat, 13 Jan 2024 01:58:26 +0000
Message-ID: <277534.rc1451090169@nixpkgs.nixlore.dev>
In-Reply-To: <277534.rc1450744275@nixpkgs.nixlore.dev>
References: <277534@nixpkgs.nixlore.dev> <277534.rc1450744275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277534#discussion_r1451090169
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -58,24 +58,115 @@ Variant of `runCommand` that forces the derivation to be built locally, it is no
>  This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr-allowSubstitutes), so only use `runCommandLocal` if you are certain the user will always have a builder for the `system` of the derivation. This should be true for most trivial use cases (e.g., just copying some files to a different location or adding symlinks) because there the `system` is usually the same as `builtins.currentSystem`.
>  :::
>  
> -## `writeTextFile`, `writeText`, `writeTextDir`, `writeScript`, `writeScriptBin` {#trivial-builder-writeText}
> +## `writeTextFile`, `writeText`, `writeTextDir`, `writeScript`, `writeScriptBin`, `writeShellScript`, `writeShellScriptBin` {#trivial-builder-textwriting}

That "#trivial-builder-writeText" section header does indeed still exist in the file at https://github.com/NixOS/nixpkgs/pull/277534/files#diff-8a106493610a86c515f3db384752ad3ae3ccfe7ec7eaa2b1bb50674e23c961e8R185 .  It doesn't point at *exactly* the same place, but it does get them to the trivial builders chapter and makes more sense in the big scheme of things to name the section headings after the functions I think.
