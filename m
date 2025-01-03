From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent: 0.10.0-unstable-2024-12-15 -> 0.15.1 / libtorrent: 0.14.0 -> 0.15.1
Date: Fri, 03 Jan 2025 14:22:34 +0000
Message-ID: <368724.rc1901830453@nixpkgs.nixlore.dev>
In-Reply-To: <368724.patch.9890298bfc32@nixpkgs.nixlore.dev>
References: <368724@nixpkgs.nixlore.dev> <368724.patch.9890298bfc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368724#discussion_r1901830453
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
> @@ -16,13 +15,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rakshasa-libtorrent";
> -  version = "0.14.0";
> +  version = "0.15.0";

https://github.com/rakshasa/libtorrent/releases/tag/v0.15.1
