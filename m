From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 12:20:18 +0000
Message-ID: <294988.rc1551572940@nixpkgs.nixlore.dev>
In-Reply-To: <294988.rc1550780654@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.rc1550780654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1551572940
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,55 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +`pkgs/by-name/yo/youtube-dl/package.nix`:
> +
> +```nix
> +{ python3Packages }:
> +
> +with python3Packages; toPythonApplication youtube-dl
> +```
> +

This is already documented in the [`pkgs/by-name` readme](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults). I thought about making the same suggestion, but IMO it's better to have that information deduplicated. Perhaps add a pointer to the readme instead?
