From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 19 Mar 2025 00:51:29 +0000
Message-ID: <387888.rc2002208776@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc2001887034@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc2001887034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2002208776
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  libudev-zero,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Take a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-files/package.nix#L12 for an example
