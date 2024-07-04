From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] binutils: fix build on Darwin
Date: Thu, 04 Jul 2024 17:48:35 +0000
Message-ID: <324613.rc1665963270@nixpkgs.nixlore.dev>
In-Reply-To: <324613.patch.33c0dd692b0c@nixpkgs.nixlore.dev>
References: <324613@nixpkgs.nixlore.dev> <324613.patch.33c0dd692b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324613#discussion_r1665963270
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/0001-libtool.m4-update-macos-version-detection-block.patch b/pkgs/development/tools/misc/binutils/0001-libtool.m4-update-macos-version-detection-block.patch
> @@ -1,47 +1,24 @@
> -From 33a8dc728eb5da3e1d3439c96810d1f6b2660b89 Mon Sep 17 00:00:00 2001
> -From: Andrew Childs <andrew.childs@bibo.com.ph>
> -Date: Tue, 22 Feb 2022 12:24:46 +0900
> +From 368f26bfece3899a8c992cfec66427266918ab80 Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>

Does it fix https://sourceware.org/PR31056? Worth mentioning it here explicitly and sending the fix upstream? Or it's already there?
