From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crust: init at 0.6
Date: Tue, 26 Mar 2024 08:52:37 +0000
Message-ID: <279769.rc1538811907@nixpkgs.nixlore.dev>
In-Reply-To: <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
References: <279769@nixpkgs.nixlore.dev> <279769.patch.5241a5ea4149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279769#discussion_r1538811907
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

@Kreyren Hi, Teres1 has been added to the code, I used the name from following code. Please check it again.
https://github.com/NixOS/nixpkgs/blob/1c2041f9dda44a9890933560d12c3b616636ec7b/pkgs/misc/uboot/default.nix#L367
