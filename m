From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: migrate to by-name
Date: Mon, 04 Mar 2024 19:17:21 +0000
Message-ID: <292127.rc1511676210@nixpkgs.nixlore.dev>
In-Reply-To: <292127.rc1510464813@nixpkgs.nixlore.dev>
References: <292127@nixpkgs.nixlore.dev> <292127.rc1510464813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292127#discussion_r1511676210
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
> @@ -76,10 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        C or C++ programs, though that is not its primary goal.
>      '';
> -    # non-copyleft, X11-style license
>      changelog = "https://github.com/ivmai/bdwgc/blob/v${finalAttrs.version}/ChangeLog";
> -    license = "https://hboehm.info/gc/license.txt";
> -    maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = platforms.all;
> +    license = "https://hboehm.info/gc/license.txt"; # non-copyleft, X11-style license

This seems fine to me, or do you think it should be different?
