From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphidget22: 0-unstable-2024-04-11 -> 1.20.20240909
Date: Thu, 14 Nov 2024 08:41:11 +0000
Message-ID: <348834.rc1841779536@nixpkgs.nixlore.dev>
In-Reply-To: <348834.patch.889493e93065@nixpkgs.nixlore.dev>
References: <348834@nixpkgs.nixlore.dev> <348834.patch.889493e93065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348834#discussion_r1841779536
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphidget22extra/package.nix b/pkgs/by-name/li/libphidget22extra/package.nix
> @@ -7,13 +7,13 @@
>    libphidget22,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Same here
