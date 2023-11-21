From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Tue, 21 Nov 2023 16:57:10 +0000
Message-ID: <268871.rc1400899647@nixpkgs.nixlore.dev>
In-Reply-To: <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev> <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#discussion_r1400899647
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -606,3 +601,95 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +
> +### Function changes {#sec-release-23.11-lib-function-changes}
> +
> +- `lib.meta.getExe pkg` now gives a warning if `pkg.meta.mainProgram` is not set,
> +  but it continues to default to the derivation name.
> +  Use `lib.meta.getExe' pkg "someBinary"` to avoid the warning and/or select a different binary.
> +- [`lib.fixedPoints.fix`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.fixedPoints.fix) has improved documentation.
> +- [`lib.lists.foldl'`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.lists.foldl-prime) has improved documentation.

This should be in a section of its own, because the functions did not change and mentioning it serves a different purpose.
