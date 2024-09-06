From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Doc/importNpmLock: general improvements
Date: Fri, 06 Sep 2024 09:04:10 +0000
Message-ID: <340019.rc1746762895@nixpkgs.nixlore.dev>
In-Reply-To: <340019.rc1746758678@nixpkgs.nixlore.dev>
References: <340019@nixpkgs.nixlore.dev> <340019.rc1746758678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340019#discussion_r1746762895
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -286,6 +298,28 @@ buildNpmPackage {
> [...]
> +
> +- `pkgs.fetchurl` for `http(s)` dependencies
> +- `builtins.fetchGit` for `git` dependencies
> +
> +It is possible to provide additional arguments as needed:
> +
> +```nix
> +  # ... omited for clarity

Sphinx has [line highlighting](https://mystmd.org/guide/code#numbering-and-highlighting), maybe we should add something like this to our system eventually.
