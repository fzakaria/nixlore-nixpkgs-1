From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Wed, 17 Apr 2024 11:48:14 +0000
Message-ID: <294988.rc1568713161@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1568713161
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,71 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +
> +with python3Packages; toPythonApplication youtube-dl
> +```
> +
> +Sometimes, the top-level Python application requires a specific Python
> +version. In such cases, do not hardcode it; instead, change the implicit default
> +value of `python3Packages` to the desired Python package set, following the
> +[pkgs/by-name](../../pkgs/by-name#changing-implicit-attribute-defaults)

Unfortunately, given the way the docs are generated, this will not create a proper link, you'll have to use the full url here instead:

```suggestion
[pkgs/by-name](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults)
```
