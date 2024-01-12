From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: document LuaLaTeX font cache
Date: Fri, 12 Jan 2024 15:39:25 +0000
Message-ID: <280080.rc1450617531@nixpkgs.nixlore.dev>
In-Reply-To: <280080.rc1450613089@nixpkgs.nixlore.dev>
References: <280080@nixpkgs.nixlore.dev> <280080.rc1450613089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280080#discussion_r1450617531
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -208,3 +208,23 @@ EOF
> [...]
>  ```
> +
> +## LuaLaTeX font cache {#sec-language-texlive-lualatex-font-cache}
> +
> +The font cache for LuaLaTeX is written to `$HOME`.
> +Therefore, it is necessary to set `$HOME` to a writable path, e.g. [before using LuaLaTeX in nix derivations](https://github.com/NixOS/nixpkgs/issues/180639):
> +```nix
> +buildCommandNoCC "lualatex-hello-world" {

done and squashed again :D
