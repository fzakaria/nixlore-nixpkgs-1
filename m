From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix documentation for stripAllFlags and stripDebugFlags
Date: Fri, 13 Dec 2024 20:22:29 +0000
Message-ID: <352127.rc1884502682@nixpkgs.nixlore.dev>
In-Reply-To: <352127.patch.d38743dce81e@nixpkgs.nixlore.dev>
References: <352127@nixpkgs.nixlore.dev> <352127.patch.d38743dce81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352127#discussion_r1884502682
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -898,7 +898,7 @@ Like `stripDebugList`, but only applies to packages’ target platform. By defau
>  
>  ##### `stripDebugFlags` {#var-stdenv-stripDebugFlags}
>  
> -Flags passed to the `strip` command applied to the files in the directories listed in `stripDebugList`. Defaults to `-S` (i.e. `--strip-debug`).
> +Flags passed to the `strip` command applied to the files in the directories listed in `stripDebugList`. Defaults to `-S -p` (i.e. `--strip-debug --preserve-dates`).

Source of truth:

https://github.com/NixOS/nixpkgs/blob/3566ab7246670a43abd2ffa913cc62dad9cdf7d5/pkgs/build-support/setup-hooks/strip.sh#L42
