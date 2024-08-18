From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sun, 18 Aug 2024 23:46:12 +0000
Message-ID: <335666.rc1721089909@nixpkgs.nixlore.dev>
In-Reply-To: <335666.patch.5b370227d11e@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.patch.5b370227d11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721089909
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/setup-hook.sh b/pkgs/development/tools/build-managers/gn/setup-hook.sh
> @@ -1,14 +1,19 @@
> +# shellcheck shell=bash disable=SC2164

## [SC2164](https://www.shellcheck.net/wiki/SC2164) Use `cd ... || exit` in case `cd` fails.

I'm assuming this is triggered by line 12. Could we land the disable on that line?
