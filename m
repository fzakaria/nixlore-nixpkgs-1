From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: add withSecure flag and programs.less.package
Date: Thu, 16 May 2024 11:34:04 +0000
Message-ID: <311928.rc1603179577@nixpkgs.nixlore.dev>
In-Reply-To: <311928.rc1601942691@nixpkgs.nixlore.dev>
References: <311928@nixpkgs.nixlore.dev> <311928.rc1601942691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311928#discussion_r1603179577
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -4,6 +4,7 @@
>  , fetchpatch
>  , ncurses
>  , pcre2
> +, withSecure ? false

To avoid the hullaballo for now, and in light of the upcoming NixOS 24.05 cut, I'll:

* keep this PR as-is
* not change the default
* not add the `lessSecure` package, since if/when we make it by default, it'd be nice to just have to the packages `pkgs.less` and `pkgs.lessFull`.
