From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 03 Apr 2025 13:52:14 +0000
Message-ID: <287852.rc2027049954@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc2026735476@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc2026735476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r2027049954
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/adjust-paths-in-unit-tests.patch b/pkgs/development/compilers/factor-lang/adjust-paths-in-unit-tests.patch
> @@ -1,28 +1,29 @@
> [...]
> +
>   { f } [ "" find-in-path ] unit-test
>   { t } [
>  -    "ls" find-in-path { "/bin/ls" "/usr/bin/ls" } member?
>  +    "ls" find-in-path not not
>   ] unit-test
> -
> +

This line is part of the context of the original file.

EDIT: For clarification, and as a context line in a diff, it must start with a space character.
