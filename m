From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sat, 01 Mar 2025 03:35:31 +0000
Message-ID: <381224.rc1976260601@nixpkgs.nixlore.dev>
In-Reply-To: <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976260601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/deb-closure-arm64.nix b/pkgs/by-name/li/libguestfs-appliance-debian/deb-closure-arm64.nix
> @@ -0,0 +1,2508 @@
> [...]
> +    (fetchurl {
> +      url = "https://snapshot.debian.org/archive/debian/20250227T210548Z/pool/main/g/gcc-14/gcc-14-base_14.2.0-16_arm64.deb";
> +      sha256 = "544bc085a363abbd25d0a7ec6ede73bdd48edaa47ce78fe9378c40af20186cdb";
> +    })
> +
> +  ]
> +
> +  [

same as the other file
