From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: diagram explaining what it means for a dependency to be propagated
Date: Tue, 05 Dec 2023 02:57:45 +0000
Message-ID: <271797.rc1414804763@nixpkgs.nixlore.dev>
In-Reply-To: <271797.rc1414586931@nixpkgs.nixlore.dev>
References: <271797@nixpkgs.nixlore.dev> <271797.rc1414586931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271797#discussion_r1414804763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -265,8 +265,14 @@ Dependencies can be broken down along three axes: their host and target platform
> [...]
> +A dependency is said to be **propagated** when some of its other-transitive
> +(non-immediate) downstream dependencies also need it as an immediate dependency;
> +for example, `dep:2` is propagated to `dep:0` (through `dep:1`) in the following
> +diagram, as `dep:2` is a dependency of `dep:0` both immediately and transitively
> +(through `dep:1`):
> +
> +![dep:2 is propagated to dep:0, as it is a dependency of dep:0 both
> +immediately and transitively (through dep:1).](./propagation.svg)

It only documents syntax extensions not in standard CommonMark, for anything else it links to [CommonMark](https://commonmark.org/), which does document images.
