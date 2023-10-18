From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwimap: fix build with clang 16
Date: Wed, 18 Oct 2023 15:11:46 +0000
Message-ID: <261764.rc1364062676@nixpkgs.nixlore.dev>
In-Reply-To: <261764.patch.05108b82141e@nixpkgs.nixlore.dev>
References: <261764@nixpkgs.nixlore.dev> <261764.patch.05108b82141e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261764#discussion_r1364062676
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/uwimap/clang-fix.patch b/pkgs/tools/networking/uwimap/clang-fix.patch
> @@ -0,0 +1,308 @@
> +Only in b: ip6
> +Only in b: osxok

Nit: remove cruft.
