From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Mon, 20 Jan 2025 22:09:36 +0000
Message-ID: <374753.rc1922877317@nixpkgs.nixlore.dev>
In-Reply-To: <374753@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r1922877317
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2-xen-images/package.nix b/pkgs/by-name/gr/grub2-xen-images/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      description = "PvGrub and PvhGrub images for use for booting PV/PVH Xen guests";
> +
> +      longDescription = ''
> +        This package provides PvGrub/PvhGrub images for booting
> +        Paravirtualized (PV) or Paravirtualized Hardware (PVH) Xen guests
> +      '';
> +
> +      platforms = platforms.gnu ++ platforms.linux;

```suggestion
      platforms = lib.platforms.linux;
```
