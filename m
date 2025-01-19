From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Sun, 19 Jan 2025 00:40:44 +0000
Message-ID: <369988.rc1921298589@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919184881@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919184881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1921298589
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0020-Use-STL-containers-instead-of-LLVM-containers.patch b/pkgs/by-name/ld/ld64/patches/0020-Use-STL-containers-instead-of-LLVM-containers.patch
> @@ -0,0 +1,2813 @@
> +From 0b4c0b560c83884ec893a63395bc37fde9e4e1da Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Wed, 13 Nov 2024 13:53:14 -0500
> +Subject: [PATCH 20/20] Use STL containers instead of LLVM containers

The problem with pointing it at my repository is I don’t tag releases. This is coming from a branch I rebase as I make changes. It’s unstable, and pinning a commit could get GC’d by GitHub. I can split out the deletions into a separate commit and repush.
