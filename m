From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Fri, 17 Jan 2025 10:30:16 +0000
Message-ID: <373891.rc1919894915@nixpkgs.nixlore.dev>
In-Reply-To: <373891.patch.ae96b319207d@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.patch.ae96b319207d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1919894915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -89,163 +108,145 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ lib.optional withGtkDoc gtk-doc
> +    ++ lib.optional withMalcontent malcontent
> +    ++ lib.optional withSeccomp libseccomp
> +    ++ lib.optional withSystemHelper polkit
> +    ++ lib.optional withSystemd systemd
> +    ++ lib.optional withXAuth xorg.libXau
> +    ++ lib.optional withZstd zstd
> +    ++ lib.optionals withWaylandSecurityContext [

We want to support wayland by default everywhere
