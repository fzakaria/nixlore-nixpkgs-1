From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 20:11:24 +0000
Message-ID: <263242.rc1375316682@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375195618@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375195618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375316682
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +, yt-dlp
> +, libadwaita
> +, libsoup_3
> +, glib-networking
> +,
> +}:
> +let
> +  # pydbus from mpris_server is constrained to python310

PR #264023 updates nuitka to latest stable release and adds support for python 3.11. Thanks to @natsukium for the helpful pointers.
