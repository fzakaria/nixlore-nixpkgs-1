From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: fix
Date: Fri, 04 Jul 2025 07:22:31 +0000
Message-ID: <422289.rc2184608772@nixpkgs.nixlore.dev>
In-Reply-To: <422289.rc2184559780@nixpkgs.nixlore.dev>
References: <422289@nixpkgs.nixlore.dev> <422289.rc2184559780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422289#discussion_r2184608772
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
> @@ -1,65 +1,96 @@
> [...]
>    stdenv,
> -  makeDesktopItem,
>    fetchurl,
> -  jdk21,
> +  dpkg,
>    wrapGAppsHook3,
> -  glib,
> +  temurin-jre-bin-21,

Thanks for the clarification. :+1: 

I recommend adding a comment explaining why switching from the default JDK helps contributors to this package.
