From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor Nixpkgs doc improvements
Date: Fri, 14 Jun 2024 19:42:19 +0000
Message-ID: <319875.rc1640267464@nixpkgs.nixlore.dev>
In-Reply-To: <319875.rc1640216038@nixpkgs.nixlore.dev>
References: <319875@nixpkgs.nixlore.dev> <319875.rc1640216038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319875#discussion_r1640267464
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -2,6 +2,7 @@
>  let
>    inherit (pkgs) lib;
>    inherit (lib) hasPrefix removePrefix;
> +  fs = lib.fileset;

Sure thing. Side note: I'm a filesystems engineer by trade, and so fs _always_ means file system to me ;-)
