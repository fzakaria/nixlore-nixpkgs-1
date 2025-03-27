From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Thu, 27 Mar 2025 07:35:04 +0000
Message-ID: <374753.rc2015831585@nixpkgs.nixlore.dev>
In-Reply-To: <374753.rc2015551390@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.rc2015551390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2015831585
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3550,6 +3550,14 @@ with pkgs;
>      xenSupport = true;
>    };
>  
> +  grub2_xen_pvh = grub2.override {
> +    xenPvhSupport = true;
> +  };
> +
> +  grub2_pvgrub_image = (callPackage ../by-name/gr/grub2_pvhgrub_image/package.nix { }).override {

done
