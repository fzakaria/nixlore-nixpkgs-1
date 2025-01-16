From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 22:03:47 +0000
Message-ID: <369988.rc1919299163@nixpkgs.nixlore.dev>
In-Reply-To: <369988.rc1919181515@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.rc1919181515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919299163
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0018-Add-dyldinfo-to-the-ld64-build.patch b/pkgs/by-name/ld/ld64/patches/0018-Add-dyldinfo-to-the-ld64-build.patch
> @@ -0,0 +1,35 @@
> +From bbe86ce2a2faff6525c487100ade3168175f8360 Mon Sep 17 00:00:00 2001
> +From: Randy Eckenrode <randy@largeandhighquality.com>
> +Date: Sun, 17 Nov 2024 10:02:34 -0500
> +Subject: [PATCH 18/20] Add dyldinfo to the ld64 build

The ld64 package includes a few other binaries already. `dyldinfo` adds ~270 KiB.
