From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: support structuredAttrs in setup hooks (part 3)
Date: Sun, 08 Sep 2024 22:32:51 +0000
Message-ID: <340592.rc1749380100@nixpkgs.nixlore.dev>
In-Reply-To: <340592.patch.88a44bc84321@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev> <340592.patch.88a44bc84321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592#discussion_r1749380100
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
> @@ -1,3 +1,5 @@
> +# shellcheck shell=bash disable=SC2154,SC2164

https://www.shellcheck.net/wiki/SC2154 -- where's this one trigger?

https://www.shellcheck.net/wiki/SC2164 -- where's this one trigger?
