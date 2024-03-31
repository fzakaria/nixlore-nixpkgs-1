From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Sun, 31 Mar 2024 16:58:14 +0000
Message-ID: <294988.rc1545736672@nixpkgs.nixlore.dev>
In-Reply-To: <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev> <294988.patch.913bc7137722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#discussion_r1545736672
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -336,21 +336,51 @@ Python versions or modules, which is why they don't go in `python3Packages`.
> [...]
> +
> +with python3Packages; toPythonApplication youtube-dl
> +```
> +
> +::: {.note} It's not recommended to convert expressions using the old method to
> +the new one (unless you know what you're doing), since this conversio has the
> +potential to bring changes in their respective [override](#sec-pkg-override)
> +interfaces.

Also fixed a typo in the text on this one.

```suggestion
::: {.note}
It's not recommended to convert expressions using the old method to
the new one (unless you know what you're doing), since this conversion has the
potential to bring changes in their respective [override](#sec-pkg-override)
interfaces.
:::
```
