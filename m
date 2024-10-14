From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Mon, 14 Oct 2024 06:34:11 +0000
Message-ID: <348427.rc1798832872@nixpkgs.nixlore.dev>
In-Reply-To: <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1798832872
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/scarab/default.nix b/pkgs/tools/games/scarab/default.nix
> @@ -2,12 +2,15 @@
> [...]
> +  glib,
>    glibc,
>    zlib,
>    gtk3,
>    copyDesktopItems,
>    icoutils,
>    wrapGAppsHook3,
> +  writeText,

leftover input
