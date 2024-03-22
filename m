From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Fri, 22 Mar 2024 09:01:36 +0000
Message-ID: <279769.rc1535258525@nixpkgs.nixlore.dev>
In-Reply-To: <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1535258525
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/crust/default.nix b/pkgs/misc/crust/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      (fetchurl {
> +        url = "https://raw.githubusercontent.com/armbian/build/fd06307ebae7cc170f072f71687adbb65d707953/patch/crust/add-defconfig-for-orangepi-3-lts.patch";
> +        sha256 = "11dzphqzf8547fp35dj9n5zj55cqqbn7dzba6ybkrgkm0r66imx2";
> +      })
> +    ];
> +    defconfig = "orangepi_3_lts_defconfig";
> +  };
> +}

Could this one be called `crustFirmwareTeresA64`? 

Related: https://nixos.wiki/wiki/NixOS_on_ARM/OLIMEX_Teres-A64
