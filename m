From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Wed, 03 Apr 2024 04:06:22 +0000
Message-ID: <297654.rc1548885492@nixpkgs.nixlore.dev>
In-Reply-To: <297654.rc1545559251@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.rc1545559251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1548885492
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -70,28 +126,32 @@ fetchurl {
> [...]
>  
> -When building the recipe, you'll get an error message that you can use to determine the correct hash:
> +When building the package, use the error message to determine the correct hash:
>  
>  ```shell
>  $ nix-build
> -(some output removed for clarity)
> +...

I decided to defer on this one since there is already a bunch of content (from previous PRs) where I used `(some output removed for clarity)` or `(output removed for clarity)`, there are also places in the manual where `...` is used, and other places where nothing is used.

I'd like to make this part of the linting tool for docs content, which is in [the roadmap](https://discourse.nixos.org/t/a-roadmap-for-the-documentation-ecosystem/42328) for docs, so let's make this decision in the issue for the linting tool itself. And then we can apply it to all existing content to make things consistent at once.
