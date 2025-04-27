From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Sun, 27 Apr 2025 20:43:11 +0000
Message-ID: <374753.rc2062717698@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc2061110645@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc2061110645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2062717698
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2_pvhgrub_image/package.nix b/pkgs/by-name/gr/grub2_pvhgrub_image/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +          to the Dom0.
> +
> +          You will need `pkgs.grub2_xen` to build a customized PvGrub2 image.
> +          See [PvGrub2](https://wiki.xenproject.org/wiki/PvGrub2) for more
> +          explanations.
> +        '';
> +
> +    maintainers = lib.teams.xen.members;

Updated
