From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sat, 21 Dec 2024 17:48:33 +0000
Message-ID: <367011.rc1894663673@nixpkgs.nixlore.dev>
In-Reply-To: <367011.patch.eeffd96dbd1f@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.patch.eeffd96dbd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894663673
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -26,6 +26,7 @@
>    cudaPackages,
>    # Enable the Sun Grid Engine bindings
>    enableSGE ? false,
> +  enablePRRTE ? true,

Please separate this to a separate commit.
