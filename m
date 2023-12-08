From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamemode: 1.7 -> 1.8.1
Date: Fri, 08 Dec 2023 16:00:12 +0000
Message-ID: <272943.rc1420711859@nixpkgs.nixlore.dev>
In-Reply-To: <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev> <272943.patch.30a6b77c41d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943#discussion_r1420711859
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -66,24 +58,20 @@ stdenv.mkDerivation rec {
> [...]
>      appstream
>    ];
>  
> -  # Move static libraries to $static so $lib only contains dynamic libraries.
> -  postInstall = ''
> -    moveToOutput lib/*.a "$static"
> -  '';
> -

GameMode no longer generates static libraries
