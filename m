From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imgtool: remove
Date: Wed, 09 Oct 2024 00:26:20 +0000
Message-ID: <347346.rc1792644339@nixpkgs.nixlore.dev>
In-Reply-To: <347346.r2355743638@nixpkgs.nixlore.dev>
References: <347346@nixpkgs.nixlore.dev> <347346.r2355743638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347346#discussion_r1792644339
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -728,6 +728,7 @@ mapAliases {
>    imagemagick7Big = imagemagickBig; # Added 2021-02-22
>    imagemagick7 = imagemagick; # Added 2021-02-22
>    imagemagick7_light = imagemagick_light; # Added 2021-02-22
> +  imgtool = mcuboot-imgtool; # Added 2024-10-08

Please add this alias to `python-aliases.nix` instead of top-level `aliases.nix`.
