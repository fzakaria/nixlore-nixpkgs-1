From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.9.5 -> 1.10.0
Date: Sun, 17 Dec 2023 14:51:07 +0000
Message-ID: <274985.rc1429181535@nixpkgs.nixlore.dev>
In-Reply-To: <274985.patch.737c53238490@nixpkgs.nixlore.dev>
References: <274985@nixpkgs.nixlore.dev> <274985.patch.737c53238490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274985#discussion_r1429181535
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
> @@ -30,7 +30,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "A tool for creating identical machine images for multiple platforms from a single source configuration";
>      homepage    = "https://www.packer.io";
> -    license     = licenses.mpl20;
> +    license     = licenses.bsl11;

https://github.com/hashicorp/packer/commit/19055df3ec612ab556aa48e8eac2cb2d401fbab5
