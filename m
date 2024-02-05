From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:16:13 +0000
Message-ID: <286522.rc1478603231@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478603231
X-GitHub-Login: SuperSandro2000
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

Maybe it would be ebtter to use emptyPackage
