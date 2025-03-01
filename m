From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sat, 01 Mar 2025 03:34:45 +0000
Message-ID: <381224.rc1976260465@nixpkgs.nixlore.dev>
In-Reply-To: <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976260465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        (fetchurl {
> +          url = "${urlPrefix}/dists/testing/main/binary-${arch}/Packages.xz";
> +          hash =
> +            {
> +              "amd64" = "sha256-llPpp2k6wDAHTXFMT24ANUTIcj4SDsE16oc35la4JYk=";
> +              "arm64" = "sha256-EU3tANE/SB9rM1IZw80GT5UyewpWjmfcb35HYd5cHPo=";
> +            }
> +            .${arch};

same as below
