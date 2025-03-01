From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sat, 01 Mar 2025 03:29:42 +0000
Message-ID: <381224.rc1976255876@nixpkgs.nixlore.dev>
In-Reply-To: <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976255876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/deb-closure-amd64.nix b/pkgs/by-name/li/libguestfs-appliance-debian/deb-closure-amd64.nix
> @@ -0,0 +1,2548 @@
> [...]
> +    })
> +
> +    (fetchurl {
> +      url = "https://snapshot.debian.org/archive/debian/20250227T210548Z/pool/main/g/glibc/libc6_2.40-7_amd64.deb";
> +      sha256 = "5072445cef9e11283bd5aa9ceb3debdc737baf0c93ae77949096ae6fc47a2c96";
> +    })
> +
> +  ]

The generator should not put so much whitespace in this file.
