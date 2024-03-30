From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: migrate trivial files to doc-comment format
Date: Sat, 30 Mar 2024 21:55:17 +0000
Message-ID: <299986.rc1545501511@nixpkgs.nixlore.dev>
In-Reply-To: <299986.patch.b4730c14dfee@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev> <299986.patch.b4730c14dfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986#discussion_r1545501511
X-GitHub-Login: hsjobeki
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

Is this an implementation comment? If yes then we should move it into one.
