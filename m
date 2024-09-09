From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: support structuredAttrs in setup hooks (part 3)
Date: Mon, 09 Sep 2024 20:14:10 +0000
Message-ID: <340592.rc1750874755@nixpkgs.nixlore.dev>
In-Reply-To: <340592.rc1749380100@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev> <340592.rc1749380100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592#discussion_r1750874755
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
> @@ -1,3 +1,5 @@
> +# shellcheck shell=bash disable=SC2154,SC2164

Thanks, I'll file that as assumed on future reviews.
