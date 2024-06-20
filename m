From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbsd.libc: Create from constituent pkgs not hack
Date: Thu, 20 Jun 2024 20:06:12 +0000
Message-ID: <321301.rc1648071407@nixpkgs.nixlore.dev>
In-Reply-To: <321301.patch.e34c3f785631@nixpkgs.nixlore.dev>
References: <321301@nixpkgs.nixlore.dev> <321301.patch.e34c3f785631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321301#discussion_r1648071407
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -140,25 +149,12 @@ makeScopeWithSplicing' {
> [...]
> -        "lib/libresolv"
> -        "lib/librpcsvc"
> -        "lib/librt"
> -        "lib/libutil"
> -        "libexec/ld.elf_so"
> -        "sys"
> -      ];
> +      #libc = abort "asdf" self.libc-minimal;

dead debug code
