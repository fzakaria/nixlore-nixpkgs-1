From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 03:05:27 +0000
Message-ID: <369283.rc1997468794@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997468794
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,55 @@
> [...]
> +  cetz_0_3_0
> +])
> +```
> +
> +Since Typst Universe doesn't provide an way to fetch a package with a specific hash, it can be common that Typst packages' hash in nixpkgs are outdated. The example below can fix this issue.
> +
> +```nix
> +typst.withPackages.override (old: {

Wouldn't it be easier to use `overrideAttrs` ?
