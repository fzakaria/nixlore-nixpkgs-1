From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devmode: migrate into pkgs/by-name
Date: Fri, 03 Nov 2023 16:47:55 +0000
Message-ID: <265259.rc1381971979@nixpkgs.nixlore.dev>
In-Reply-To: <265259.patch.388062149deb@nixpkgs.nixlore.dev>
References: <265259@nixpkgs.nixlore.dev> <265259.patch.388062149deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265259#discussion_r1381971979
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -114,4 +118,11 @@
>          "${lib.getBin server}/bin/server"
>      '';
>  in
> -  devmode
> +  devmode //

perhaps use overrideAttrs here?
