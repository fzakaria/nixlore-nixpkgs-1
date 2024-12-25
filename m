From: "Chais" <Chais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] goverlay: 0.7.1 -> 1.2
Date: Wed, 25 Dec 2024 21:54:00 +0000
Message-ID: <368202.rc1897485789@nixpkgs.nixlore.dev>
In-Reply-To: <368202.rc1897481913@nixpkgs.nixlore.dev>
References: <368202@nixpkgs.nixlore.dev> <368202.rc1897481913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368202#discussion_r1897485789
X-GitHub-Login: Chais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
> @@ -1,91 +1,73 @@
> [...]
> +  stdenv,
>    systemd,
>    util-linux,
>    vulkan-tools,
>    which,
> -  nix-update-script,
> +  wrapQtAppsHook,
>  }:

The sorting I can split out, I'm not sure how useful the removal of `find-xdg-data-files` is on its own. It was required with 0.7.1 but isn't with 1.2. Unless you're referring of the deletion of `find-xdg-data-files.patch`, than I can easily separate.
