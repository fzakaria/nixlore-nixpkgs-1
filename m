From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Wed, 03 Apr 2024 18:17:40 +0000
Message-ID: <295847.rc1550244123@nixpkgs.nixlore.dev>
In-Reply-To: <295847.patch.de7eddb27e56@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev> <295847.patch.de7eddb27e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#discussion_r1550244123
X-GitHub-Login: jtojnar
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

This regressed the prompts yet again. Previously:

- https://github.com/NixOS/nixpkgs/pull/77683
- https://github.com/NixOS/nixos-homepage/issues/1094
- https://github.com/NixOS/nixos-homepage/pull/492
