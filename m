From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Wed, 12 Jun 2024 21:02:39 +0000
Message-ID: <310617.rc1637085722@nixpkgs.nixlore.dev>
In-Reply-To: <310617.r2114214553@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.r2114214553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637085722
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/babeltrace/common.nix b/pkgs/development/tools/misc/babeltrace/common.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, autoreconfHook
> +, pkg-config
> +, glib
> +, elfutils
> +

I'd not separate the `pname` and `version` from the other arguments...
