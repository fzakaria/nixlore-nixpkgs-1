From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Mon, 23 Oct 2023 03:57:35 +0000
Message-ID: <262648.rc1368097820@nixpkgs.nixlore.dev>
In-Reply-To: <262648.r1691668568@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev> <262648.r1691668568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1368097820
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,56 @@
> [...]
> +
> +As mentioned above, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute. A builder like this is said to support **function-based attribute recursion**.
> +
> +As [`stdenv.mkDerivation`'s support of function-based attribute recursion](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style builders don't necessarily come with such support.
> +
> +The Nixpkgs library function `lib.customisation.extendMkDerivation` can be used to define a builders with recursive attributes support from an existing one.
> +
> +### Example {#ssec-build-helpers-finalattrs-example}

This should use an `:::{example}` block, but I wouldn't... block on that.
