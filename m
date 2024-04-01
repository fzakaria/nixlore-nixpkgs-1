From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Mon, 01 Apr 2024 20:08:01 +0000
Message-ID: <298849.rc1546795373@nixpkgs.nixlore.dev>
In-Reply-To: <298849.rc1546358080@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev> <298849.rc1546358080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#discussion_r1546795373
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
> @@ -49,7 +49,6 @@ addMakeFlags() {
>    makeFlags="LIBDIR=${!outputLib}/lib $makeFlags"
>    makeFlags="SHLIBDIR=${!outputLib}/lib $makeFlags"
>    makeFlags="SHAREDIR=${!outputLib}/share $makeFlags"
> -  makeFlags="MANDIR=${!outputMan}/share/man $makeFlags"

hmmm - this seems to be an @artemist commit, https://github.com/rhelmot/nixpkgs/commit/3e2e56f462fc048e63f5d201f0b882536618adba. Files from it might be missing from this PR...
