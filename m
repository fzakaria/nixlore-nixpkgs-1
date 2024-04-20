From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkboot: init
Date: Sat, 20 Apr 2024 20:48:22 +0000
Message-ID: <303370.rc1573397606@nixpkgs.nixlore.dev>
In-Reply-To: <303370.patch.27843dd41023@nixpkgs.nixlore.dev>
References: <303370@nixpkgs.nixlore.dev> <303370.patch.27843dd41023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303370#discussion_r1573397606
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/rockchip-linux/rkbin";
>      license = licenses.unfreeRedistributable;
>      maintainers = with maintainers; [ thefossguy ];
> -    platforms = [ "aarch64-linux" ];
> +    platforms = lib.platforms.all;

`lib.platform.linux` maybe. `box` ony runs on those.
