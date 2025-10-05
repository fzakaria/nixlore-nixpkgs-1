From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 05 Oct 2025 13:23:55 +0000
Message-ID: <371092.rc2404484228@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2401285492@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2401285492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2404484228
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -80,6 +80,7 @@ let
>            "--disable-decimal-float" # requires libc
>            "--disable-libmpx" # requires libc
>            "--disable-hosted-libstdcxx" # requires libc
> +          "--disable-hosted-libstdcxx"

Ah my bad, this probably happened during a rebase
