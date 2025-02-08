From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Improve gradle section
Date: Sat, 08 Feb 2025 16:01:54 +0000
Message-ID: <380165.rc1947857431@nixpkgs.nixlore.dev>
In-Reply-To: <380165.patch.7cf1e81bf127@nixpkgs.nixlore.dev>
References: <380165@nixpkgs.nixlore.dev> <380165.patch.7cf1e81bf127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380165#discussion_r1947857431
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -87,30 +88,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    pkg = self;
> +    pkg = finalAttrs.finalPackage;
>      data = ./deps.json;
>    };
> -}; in self
> +})
>  ```
> +The limitation of this method is you cannot override the `pkg`

```suggestion
The limitation of this method is that you cannot override the `pkg` derivation's arguments.
```
