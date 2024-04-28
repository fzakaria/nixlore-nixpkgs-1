From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Sun, 28 Apr 2024 14:50:59 +0000
Message-ID: <294988.rc1582195606@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1582195606
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,72 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +
> +```nix
> +{ python3Packages }:
> +
> +with python3Packages; toPythonApplication youtube-dl
> +```
> +
> +Sometimes, the top-level Python application requires a specific Python

@ShamrockLee 

> Do we need to remind people to follow the "[changing the implicit default value](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults)" guide of name-based package directory when using a specific Python version?

I have done it here, line 377
