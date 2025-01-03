From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent: 0.10.0-unstable-2024-12-15 -> 0.15.1 / libtorrent: 0.14.0 -> 0.15.1
Date: Fri, 03 Jan 2025 13:50:01 +0000
Message-ID: <368724.rc1901803390@nixpkgs.nixlore.dev>
In-Reply-To: <368724.patch.c30b953d03cf@nixpkgs.nixlore.dev>
References: <368724@nixpkgs.nixlore.dev> <368724.patch.c30b953d03cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368724#discussion_r1901803390
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
> @@ -20,13 +20,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rakshasa-rtorrent";
> -  version = "0.10.0-unstable-2024-12-15";
> +  version = "0.15.0-unstable-2024-12-26";

Thank you for updating this. [v0.15.1](https://github.com/rakshasa/rtorrent/releases/tag/v0.15.1) is out now, so please bump to that. Also, could you please remove the "unstable" suffix and a rev hash, this release is properly tagged upstream.
