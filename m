From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 25 Nov 2024 15:15:47 +0000
Message-ID: <357608.rc1856794853@nixpkgs.nixlore.dev>
In-Reply-To: <357608.r2458715870@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.r2458715870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1856794853
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19220,4 +19220,6 @@ with pkgs;
>    tree-from-tags = callPackage ../by-name/tr/tree-from-tags/package.nix {
>      ruby = ruby_3_1;
>    };
> +
> +  ipbus-uhal = callPackage ../development/embedded/fpga/ipbus-uhal/uhal.nix { };

Avoid adding more packages to `all-packages.nix` - use the new by-name scheme instead (see pkgs/by-name/README.md)
