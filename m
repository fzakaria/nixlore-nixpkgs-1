From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Thu, 21 Mar 2024 04:33:30 +0000
Message-ID: <292667.rc1533235280@nixpkgs.nixlore.dev>
In-Reply-To: <292667.rc1532217294@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev> <292667.rc1532217294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#discussion_r1533235280
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  ROCKCHIP_TPL_RK3588 = "bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2400MHz_v1.16.bin";
> +
> +  meta = with lib; {
> +    description = "Rockchip proprietary bootloader blobs";
> +    homepage = "https://github.com/rockchip-linux/rkbin";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ thefossguy ];

You can send it directly to staging, or send it to master and it'll get auto-merged into staging in a few hours.
