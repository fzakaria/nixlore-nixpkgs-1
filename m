From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkboot: init
Date: Thu, 11 Apr 2024 14:21:26 +0000
Message-ID: <303370.rc1561110764@nixpkgs.nixlore.dev>
In-Reply-To: <303370.patch.8463dad6c820@nixpkgs.nixlore.dev>
References: <303370@nixpkgs.nixlore.dev> <303370.patch.8463dad6c820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303370#discussion_r1561110764
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkboot/package.nix b/pkgs/by-name/rk/rkboot/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mv rkboot $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Rockchip proprietary spl bootloader blobs";
> +    homepage = "https://github.com/rockchip-linux/rkbin";
> +    license = licenses.unfreeRedistributable;
> +    maintainers = with maintainers; [ thefossguy ];

wrong maintainer :)
rest lgtm
