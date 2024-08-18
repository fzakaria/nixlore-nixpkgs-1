From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sun, 18 Aug 2024 23:54:08 +0000
Message-ID: <335666.rc1721091460@nixpkgs.nixlore.dev>
In-Reply-To: <335666.patch.e3191276d9e3@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.patch.e3191276d9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721091460
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.9/setup-hook.sh b/pkgs/development/compilers/zig/0.9/setup-hook.sh
> @@ -1,5 +1,6 @@
>  # shellcheck shell=bash disable=SC2154,SC2086

## [SC2154](https://www.shellcheck.net/wiki/SC2154) var is referenced but not assigned.

What triggers this lint?

## [SC2086](https://www.shellcheck.net/wiki/SC2086) Double quote to prevent globbing and word splitting.

What triggers this lint?
