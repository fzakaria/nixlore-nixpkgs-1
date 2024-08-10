From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: add package option
Date: Sat, 10 Aug 2024 22:39:41 +0000
Message-ID: <333437.rc1712783992@nixpkgs.nixlore.dev>
In-Reply-To: <333437.patch.2ba76c02c0e1@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev> <333437.patch.2ba76c02c0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437#discussion_r1712783992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
> @@ -193,5 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.gpl2Plus;
>      maintainers = teams.gnome.members;
>      platforms = platforms.linux;
> +    mainProgram = "gdm";

The executable is not really be supposed to run by end user e.g. with `nix run` so I don’t see much of a point in this this.
