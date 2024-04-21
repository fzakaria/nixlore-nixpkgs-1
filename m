From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayosd: unstable-2023-09-26 -> 0-unstable-2024-04-15
Date: Sun, 21 Apr 2024 07:07:20 +0000
Message-ID: <305672.rc1573645581@nixpkgs.nixlore.dev>
In-Reply-To: <305672.rc1573642181@nixpkgs.nixlore.dev>
References: <305672@nixpkgs.nixlore.dev> <305672.rc1573642181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305672#discussion_r1573645581
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
> @@ -12,25 +12,26 @@
> [...]
>  , stdenv
>  , udev
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "swayosd";
> -  version = "unstable-2023-09-26";
> +  version = "unstable-2024-04-15";

you will also need to adjust commit message and PR title
