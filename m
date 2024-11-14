From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzfse: modernize derivation
Date: Thu, 14 Nov 2024 07:51:52 +0000
Message-ID: <348766.rc1841717042@nixpkgs.nixlore.dev>
In-Reply-To: <348766.rc1832148540@nixpkgs.nixlore.dev>
References: <348766@nixpkgs.nixlore.dev> <348766.rc1832148540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348766#discussion_r1841717042
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lz/lzfse/package.nix b/pkgs/by-name/lz/lzfse/package.nix
> @@ -1,29 +1,34 @@
> [...]
>        It targets similar compression rates at higher compression and decompression speed compared to deflate using zlib.
>      '';
> -    platforms = platforms.unix;
> -    license = licenses.bsd3;
> -    maintainers = [ ];
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ KSJ2000 ];

Added in https://github.com/NixOS/nixpkgs/pull/348979, waiting on [a rebase](https://github.com/NixOS/nixpkgs/pull/348979#issuecomment-2475643855)
