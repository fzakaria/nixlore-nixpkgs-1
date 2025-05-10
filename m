From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: include extensions for GNOME 48
Date: Sat, 10 May 2025 08:23:59 +0000
Message-ID: <405612.rc2083026679@nixpkgs.nixlore.dev>
In-Reply-To: <405612.patch.582ffa592e28@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev> <405612.patch.582ffa592e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612#discussion_r2083026679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    extensionPortalSlug = "pano";
> +    extensionUuid = "pano@elhan.io";
> +  };
> +
> +  meta = with lib; {
> +    description = "Next-gen Clipboard Manager for Gnome Shell";
> +    homepage = "https://github.com/oae/gnome-shell-pano";
> +    license = licenses.gpl2;

`gpl2` is unclear, see https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.

The correct one is `gpl2Plus`:

https://github.com/oae/gnome-shell-pano/blob/591570269c599a84a041604b35c2bb4165086c22/package.json#L6
