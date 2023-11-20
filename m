From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: fix dependency bug, add docs and release notes
Date: Mon, 20 Nov 2023 12:17:57 +0000
Message-ID: <268613.rc1399122775@nixpkgs.nixlore.dev>
In-Reply-To: <268613.rc1398623497@nixpkgs.nixlore.dev>
References: <268613@nixpkgs.nixlore.dev> <268613.rc1398623497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268613#discussion_r1399122775
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -551,6 +551,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - The argument `vendorSha256` of `buildGoModule` is deprecated. Use `vendorHash` instead. ([\#259999](https://github.com/NixOS/nixpkgs/pull/259999))
>  
> +- TeX Live environments can now be built with the new `texlive.withPackages` and creating custom TeX packages has been simplified.

It's probably not. There are no tests, and I assume, you plan to deprecate/remove it.
