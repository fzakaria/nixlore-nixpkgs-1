From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Thu, 21 Dec 2023 23:11:24 +0000
Message-ID: <275283.rc1434581809@nixpkgs.nixlore.dev>
In-Reply-To: <275283.rc1434543370@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.rc1434543370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1434581809
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -90,8 +90,8 @@ in
>      };
>  
>      package = lib.mkPackageOption pkgs "systemd-repart" {
> -      default = "systemd";
> -      example = "pkgs.systemdMinimal.override { withCryptsetup = true; }";
> +      default = [ "buildPackages" "systemd" ];

added
