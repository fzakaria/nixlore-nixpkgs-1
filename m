From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: add withSecure flag and programs.less.package
Date: Thu, 16 May 2024 03:02:13 +0000
Message-ID: <311928.rc1602529130@nixpkgs.nixlore.dev>
In-Reply-To: <311928.rc1601942691@nixpkgs.nixlore.dev>
References: <311928@nixpkgs.nixlore.dev> <311928.rc1601942691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311928#discussion_r1602529130
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -4,6 +4,7 @@
>  , fetchpatch
>  , ncurses
>  , pcre2
> +, withSecure ? false

This change will cause a serious hullaballo - starting by ofBorg theemself screaming a whole bunch of mass-rebuild tags.

However I vote for secure-by-default.
