From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation for the builders (renamed: build helpers)
Date: Wed, 03 Jan 2024 18:57:33 +0000
Message-ID: <262648.rc1440815937@nixpkgs.nixlore.dev>
In-Reply-To: <262648.rc1368097820@nixpkgs.nixlore.dev>
References: <262648@nixpkgs.nixlore.dev> <262648.rc1368097820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262648#discussion_r1440815937
X-GitHub-Login: ShamrockLee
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

> It's a pity that we don't have a way to link against the documentation of each function.

Update:

We do have a way to link against it. The anchor would be `finction-library-lib.customisation.extendMkDerivation`. I really hope these automatic generation of anchors could be mentioned somewhere in the documentation.
