From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Thu, 14 Mar 2024 15:59:36 +0000
Message-ID: <294383.rc1525130671@nixpkgs.nixlore.dev>
In-Reply-To: <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev> <294383.patch.e3c0fdbc34f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#discussion_r1525130671
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -740,3 +740,23 @@ Names of files and directories should be in lowercase, with dashes between words
>  
>    As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
>    If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
> +
> +#### Use of `with`
> +
> +`with` is a somewhat controversial feature of nix syntax, it can reduce repition, but easily can make code unreadable or buggy if used carelessly.

```suggestion
`with` is a somewhat controversial feature of nix syntax, it can reduce repetition, but easily can make code unreadable or buggy if used carelessly.
```
