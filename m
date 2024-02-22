From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Thu, 22 Feb 2024 20:01:15 +0000
Message-ID: <289701.rc1499871734@nixpkgs.nixlore.dev>
In-Reply-To: <289701.patch.5533f8b7189e@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev> <289701.patch.5533f8b7189e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#discussion_r1499871734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logiops_0_2_3/package.nix b/pkgs/by-name/lo/logiops_0_2_3/package.nix
> @@ -11,7 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-1v728hbIM2ODtB+r6SYzItczRJCsbuTvhYD2OUM1+/E=";
>    };
>  
> -  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR =

Since we are not changing anything else in this file, we should keep the formatting
