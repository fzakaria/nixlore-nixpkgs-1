From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: fix reduce logging patch URL
Date: Sat, 30 Nov 2024 06:19:00 +0000
Message-ID: <360182.rc1864104840@nixpkgs.nixlore.dev>
In-Reply-To: <360182.rc1864062654@nixpkgs.nixlore.dev>
References: <360182@nixpkgs.nixlore.dev> <360182.rc1864062654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360182#discussion_r1864104840
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>  
>      (fetchpatch {
>        name = "rtkit-daemon-dont-log-debug-messages-by-default.patch";
> -      url = "https://github.com/heftig/rtkit/pull/33/commits/ad649ee491ed1a41537774ad11564a208e598a09.patch";
> +      url = "https://github.com/heftig/rtkit/pull/33/commits/4880b9c67628a781bdb183dcdc69f12cb829817d.patch";

Done.
