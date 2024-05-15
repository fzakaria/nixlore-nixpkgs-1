From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: add withSecure flag and programs.less.package
Date: Wed, 15 May 2024 16:31:01 +0000
Message-ID: <311928.rc1601942691@nixpkgs.nixlore.dev>
In-Reply-To: <311928.patch.b685c22bba45@nixpkgs.nixlore.dev>
References: <311928@nixpkgs.nixlore.dev> <311928.patch.b685c22bba45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311928#discussion_r1601942691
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

Why not making it true by default?
