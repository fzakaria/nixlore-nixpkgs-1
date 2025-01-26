From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.15.0 -> 2.16.0
Date: Sun, 26 Jan 2025 00:49:18 +0000
Message-ID: <375309.c2614155232@nixpkgs.nixlore.dev>
In-Reply-To: <375309@nixpkgs.nixlore.dev>
References: <375309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375309#issuecomment-2614155232
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it build for you? It looks like it's missing a shebang fix for tests (and/or a missing `python3` depend):
> 
> ```
> $ nix build --no-link github:NixOS/nixpkgs/pull/375309/merge#fontconfig -L
> ...
> fontconfig> FAIL: check-whitespace-in-args
> ...
> fontconfig> .. contents:: :depth: 2
> fontconfig> FAIL: check-whitespace-in-args
> fontconfig> ==============================
> fontconfig> ./check-whitespace-in-args: line 6: ../doc/check-whitespace-in-args.py: cannot execute: required file not found
> fontconfig> FAIL check-whitespace-in-args (exit status: 127)
> ...
> fontconfig> make: *** [Makefile:629: check-recursive] Error 1
> ```
> 

yes (maybe something in staging changed after the pull request was created)
