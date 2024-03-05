From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: migrate to by-name
Date: Tue, 05 Mar 2024 11:14:28 +0000
Message-ID: <292127.rc1512650949@nixpkgs.nixlore.dev>
In-Reply-To: <292127.rc1510464813@nixpkgs.nixlore.dev>
References: <292127@nixpkgs.nixlore.dev> <292127.rc1510464813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292127#discussion_r1512650949
X-GitHub-Login: AndersonTorres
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

My memory is bad today to catch links.
I remember an issue about those license links. Since they do not have a full structure like the ones in licenses file, they were being treated as "free by default".
