From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.packagesFromDirectoryRecursive: mark directories with `recurseIntoAttrs`
Date: Mon, 30 Dec 2024 22:15:10 +0000
Message-ID: <369421.rc1899821241@nixpkgs.nixlore.dev>
In-Reply-To: <369421.rc1899630497@nixpkgs.nixlore.dev>
References: <369421@nixpkgs.nixlore.dev> <369421.rc1899630497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369421#discussion_r1899821241
X-GitHub-Login: nicoonoclaste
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

Done, now going through the netbsd drvs to do the same
