From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpaperd: 1.0.1 -> 1.1.0
Date: Mon, 25 Nov 2024 16:41:56 +0000
Message-ID: <357623.rc1856935580@nixpkgs.nixlore.dev>
In-Reply-To: <357623.patch.bb0a31f7c471@nixpkgs.nixlore.dev>
References: <357623@nixpkgs.nixlore.dev> <357623.patch.bb0a31f7c471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357623#discussion_r1856935580
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
> @@ -2,16 +2,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "wpaperd";
> -  version = "1.0.1";
> +  version = "1.1.0";

Version [`1.1.1`](https://github.com/danyspin97/wpaperd/releases/tag/1.1.1) was just released. That solves https://github.com/danyspin97/wpaperd/issues/104
