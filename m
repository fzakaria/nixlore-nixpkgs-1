From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: change some generic free to specific license part 2
Date: Sat, 16 Mar 2024 01:41:58 +0000
Message-ID: <295997.rc1527015556@nixpkgs.nixlore.dev>
In-Reply-To: <295997.patch.647e3983cd74@nixpkgs.nixlore.dev>
References: <295997@nixpkgs.nixlore.dev> <295997.patch.647e3983cd74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295997#discussion_r1527015556
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/90secondportraits/default.nix b/pkgs/games/90secondportraits/default.nix
> @@ -45,7 +45,7 @@ in stdenv.mkDerivation rec {
>      description = "A silly speed painting game";
>      maintainers = with maintainers; [ leenaars ];
>      platforms = platforms.linux;
> -    license = licenses.free;
> +    license = with licenses; [ zlib cc-by-sa-40 cc-by-sa-30 x11 ];

`./middleclass/MIT-LICENSE.txt` too
