From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:36:25 +0000
Message-ID: <286522.rc1478719555@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478603231@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478603231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478719555
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      # Alias because it's just data
> +      plasma-wayland-protocols = libsForQt5.plasma-wayland-protocols;
> +
> +      selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
> +
> +      alpaka = self.callPackage ./misc/alpaka {};
> +      kdiagram = self.callPackage ./misc/kdiagram {};

For what, the stub? I'm not sure it's necessary, mkDerivation will ignore nulls.
