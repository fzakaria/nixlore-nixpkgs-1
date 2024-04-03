From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Wed, 03 Apr 2024 18:34:28 +0000
Message-ID: <295847.rc1550266352@nixpkgs.nixlore.dev>
In-Reply-To: <295847.rc1550244123@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev> <295847.rc1550244123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#discussion_r1550266352
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overrides.css b/doc/overrides.css
> @@ -1,22 +0,0 @@
> [...]
> -    width: 1em;
> -}
> -
> -.calloutlist img {
> -    width: 1.5em;
> -}
> -
> -.prompt,

Prompts were selectable before this change. See e.g. [this snapshot](https://web.archive.org/web/20240124234518/https://nixos.org/manual/nixpkgs/unstable/) from Jan 24.

Having said that, highlight.js seems to add [certain classes](https://highlightjs.readthedocs.io/en/latest/css-classes-reference.html#stylable-scopes) that will help make prompts unselectable again. I'll work on a fix for this (likely tomorrow).
