From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 18:58:19 +0000
Message-ID: <369421.rc1899735568@nixpkgs.nixlore.dev>
In-Reply-To: <369421.rc1899630497@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev> <369421.rc1899630497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#discussion_r1899735568
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -104,7 +104,7 @@ lib.makeOverridable (
>            rhelmot
>            artemist
>          ];
> -        platforms = lib.platforms.unix;
> +        platforms = lib.platforms.freebsd;

That's fair. If you want to change this default, can you take all the freebsd derivations that _did_ build successfully for linux and mark them as platforms = unix?
