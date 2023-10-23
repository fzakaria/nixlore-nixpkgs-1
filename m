From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Mon, 23 Oct 2023 04:01:00 +0000
Message-ID: <262648.rc1368098933@nixpkgs.nixlore.dev>
In-Reply-To: <262648.r1691668568@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev> <262648.r1691668568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1368098933
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,56 @@
> [...]
> +
> +[`stdenv.mkDerivation`](#part-stdenv) is the most widely used builder, and serves as a basis for many other builders.
> +In addition, it offers various options to customize parts of the builds.
> +
> +There is no uniform interface for builders.
> +[](#chap-trivial-builders) and [fetchers](#chap-pkgs-fetchers) have various input types for convenience, but [language- or framework-specific builders](#chap-language-support) tend to follow the style of `stdenv.mkDerivation`, which accepts an attribute set or a fixed-point function taking an attribute set.
> +
> +## Function-based attribute recursion support in builders {#sec-build-helpers-finalattrs}

This is quite a mouthful...

How about

```suggestion
## Fixed-point parameters to build helpers {#sec-build-helpers-finalattrs}
```

@roberth @infinisil
