From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Fri, 15 Mar 2024 00:15:35 +0000
Message-ID: <295847.rc1525620336@nixpkgs.nixlore.dev>
In-Reply-To: <295847.rc1525380803@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev> <295847.rc1525380803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#discussion_r1525620336
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/tests/test_html.py b/pkgs/tools/nix/nixos-render-docs/src/tests/test_html.py
> @@ -167,7 +167,7 @@ def test_full() -> None:
>            man(1)
>           </a> reference
> 
> -        <a id="b" />some <a id="a" />nested anchors
> +        <a id="b"></a>some <a id="a"></a>nested anchors

cc @pennae to sanity check this and the fixes I made in nrd
