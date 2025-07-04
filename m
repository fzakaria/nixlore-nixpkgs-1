From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: fix
Date: Fri, 04 Jul 2025 06:52:31 +0000
Message-ID: <422289.rc2184559780@nixpkgs.nixlore.dev>
In-Reply-To: <422289.patch.9b1bb7c00a5f@nixpkgs.nixlore.dev>
References: <422289@nixpkgs.nixlore.dev> <422289.patch.9b1bb7c00a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422289#discussion_r2184559780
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

note(non-blocking): I'm unsure if this change is an improvement over current `jdk21`. However, the replaced version worked locally at least for page extraction.
