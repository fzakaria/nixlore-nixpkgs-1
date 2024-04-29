From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stduuid: fix cmake version
Date: Mon, 29 Apr 2024 12:41:05 +0000
Message-ID: <307320.rc1583026681@nixpkgs.nixlore.dev>
In-Reply-To: <307320.rc1581917083@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev> <307320.rc1581917083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320#discussion_r1583026681
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stduuid/fix-version.patch b/pkgs/development/libraries/stduuid/fix-version.patch
> @@ -0,0 +1,60 @@
> +From c889d9f8b419ced3254ec552c81993bab81fa841 Mon Sep 17 00:00:00 2001

Hum, the things are a bit more complicated.
The upstream have seen no updates in two years, and there are useful pull requests from December that weren't merged.

For now your solution is fine.
