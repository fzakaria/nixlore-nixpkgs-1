From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 115-unstable-2023-11-13 -> 115-unstable-2024-02-17
Date: Fri, 23 Feb 2024 13:04:37 +0000
Message-ID: <290063.rc1500634337@nixpkgs.nixlore.dev>
In-Reply-To: <290063.rc1499824771@nixpkgs.nixlore.dev>
References: <290063@nixpkgs.nixlore.dev> <290063.rc1499824771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290063#discussion_r1500634337
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/higan/default.nix b/pkgs/applications/emulators/bsnes/higan/default.nix
> @@ -152,7 +171,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> -    broken = stdenv.isDarwin;

I will break this again.
