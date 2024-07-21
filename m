From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoPackage: deprecate
Date: Sun, 21 Jul 2024 10:47:32 +0000
Message-ID: <328876.rc1685708449@nixpkgs.nixlore.dev>
In-Reply-To: <328876.patch.653e79254a49@nixpkgs.nixlore.dev>
References: <328876@nixpkgs.nixlore.dev> <328876.patch.653e79254a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328876#discussion_r1685708449
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -66,6 +66,25 @@ The following is an example expression using `buildGoModule`:
>  
>  The function `buildGoPackage` builds legacy Go programs, not supporting Go modules.
>  
> +::: {.warning}
> +`buildGoPackage` is deprecated and will be removed in for the 25.05 release.

```suggestion
`buildGoPackage` is deprecated and will be removed for the 25.05 release.
```
