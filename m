From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Thu, 16 Jan 2025 02:19:40 +0000
Message-ID: <373897.rc1917571540@nixpkgs.nixlore.dev>
In-Reply-To: <373897.patch.765478f52fca@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev> <373897.patch.765478f52fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#discussion_r1917571540
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  nativeBuildInputs = [
> +    just
> +    pkg-config
> +    makeBinaryWrapper
> +  ];
> +
> +  # Largely based on lilyinstarlight's work linked below
> +  # https://github.com/lilyinstarlight/nixos-cosmic/blob/main/pkgs/cosmic-player/package.nix

Maybe move this up a bit more to before `buildRustPackage`?
