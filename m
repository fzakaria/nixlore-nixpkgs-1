From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwimap: fix build with clang 16
Date: Thu, 19 Oct 2023 00:22:57 +0000
Message-ID: <261764.rc1364726472@nixpkgs.nixlore.dev>
In-Reply-To: <261764.rc1364062676@nixpkgs.nixlore.dev>
References: <261764@nixpkgs.nixlore.dev> <261764.rc1364062676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261764#discussion_r1364726472
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/uwimap/clang-fix.patch b/pkgs/tools/networking/uwimap/clang-fix.patch
> @@ -0,0 +1,308 @@
> +Only in b: ip6
> +Only in b: osxok

Thanks. I pushed an update PR without the cruft.
