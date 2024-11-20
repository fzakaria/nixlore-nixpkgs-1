From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ipu6-drivers: fix build on Linux >= 6.12, bump
Date: Wed, 20 Nov 2024 07:51:54 +0000
Message-ID: <357050.rc1849766315@nixpkgs.nixlore.dev>
In-Reply-To: <357050.patch.029a990d27d1@nixpkgs.nixlore.dev>
References: <357050@nixpkgs.nixlore.dev> <357050.patch.029a990d27d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357050#discussion_r1849766315
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ipu6-drivers/default.nix b/pkgs/os-specific/linux/ipu6-drivers/default.nix
> @@ -1,22 +1,25 @@
>  { lib
>  , stdenv
>  , fetchFromGitHub
> +, fetchpatch

fetchpatch is not being used anywhere
