From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-manager: use fetchCargoVendor
Date: Wed, 05 Mar 2025 23:20:36 +0000
Message-ID: <387426.rc1982323213@nixpkgs.nixlore.dev>
In-Reply-To: <387426.rc1982319250@nixpkgs.nixlore.dev>
References: <387426@nixpkgs.nixlore.dev> <387426.rc1982319250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387426#discussion_r1982323213
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firmware-manager/package.nix b/pkgs/by-name/fi/firmware-manager/package.nix
> @@ -23,13 +23,8 @@ stdenv.mkDerivation rec {
> [...]
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "ecflash-0.1.0" = "sha256-W613wbW54R65/rs6oiPAH/qov2OVEjMMszpUJdX4TxI=";
> -      "system76-firmware-1.0.51" = "sha256-+GPz7uKygGnFUptQEGYWkEdHgxBc65kLZqpwZqtwets=";
> -    };
> -  };
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-LooE5jU4G1QHYTa/sB95W6VJs7lY7sjHI9scUaZRmq4=";

you are correct. I was just passing through all my opened MRs. thanks for your thorough reviews.
