From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 05:58:59 +0000
Message-ID: <315176.rc1616634944@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.bcaca23529cd@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.bcaca23529cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616634944
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/patches/13.1/compat-install-dirs.patch
> @@ -2,12 +2,11 @@ diff --git a/tools/build/Makefile b/tools/build/Makefile
> [...]
>  +++ b/tools/build/Makefile
> -@@ -327,15 +327,15 @@ host-symlinks:
> +@@ -327,14 +327,14 @@ host-symlinks:
>   # and cross-tools stages. We do this here using mkdir since mtree may not exist
>   # yet (this happens if we are crossbuilding from Linux/Mac).
>   INSTALLDIR_LIST= \
>  -	bin \
> --	lib/casper \

Complicates things in what way?
