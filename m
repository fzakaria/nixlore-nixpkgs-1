From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sat, 30 Mar 2024 22:12:53 +0000
Message-ID: <299986.rc1545503595@nixpkgs.nixlore.dev>
In-Reply-To: <299986.rc1545501511@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.rc1545501511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1545503595
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -1,8 +1,9 @@
> [...]
> - *
> - * Please implement (mostly) exhaustive unit tests
> - * for new functions in `./tests.nix`.
> - */
> +/**
> +  Library of low-level helper functions for nix expressions.
> +
> +  Please implement (mostly) exhaustive unit tests

this definitely does not belong in the nix manual, it should not be a doc comment.
