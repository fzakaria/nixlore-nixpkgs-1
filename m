From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 20:55:42 +0000
Message-ID: <369988.rc1919184881@nixpkgs.nixlore.dev>
In-Reply-To: <369988.r2557251369@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.r2557251369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919184881
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0020-Use-STL-containers-instead-of-LLVM-containers.patch b/pkgs/by-name/ld/ld64/patches/0020-Use-STL-containers-instead-of-LLVM-containers.patch
> @@ -0,0 +1,2813 @@
> +From 0b4c0b560c83884ec893a63395bc37fde9e4e1da Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Wed, 13 Nov 2024 13:53:14 -0500
> +Subject: [PATCH 20/20] Use STL containers instead of LLVM containers

Can we split out (or just drop) the file deletions here, since they shouldn’t be necessary to have in Nixpkgs and the huge patch adds to tarball bloat and brings Safari to its knees? :)
