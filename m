From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-calculator: init at 0.1.1
Date: Wed, 05 Feb 2025 10:01:46 +0000
Message-ID: <379412.rc1942574048@nixpkgs.nixlore.dev>
In-Reply-To: <379412.rc1942484014@nixpkgs.nixlore.dev>
References: <379412@nixpkgs.nixlore.dev> <379412.rc1942484014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379412#discussion_r1942574048
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-calculator/package.nix b/pkgs/by-name/co/cosmic-ext-calculator/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  xorg,
> +  wayland,
> +  vulkan-loader,
> +  cosmic-icons,
> +  nix-update-script,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosmic-ext-calculator";

Ok thanks for the heads up.
