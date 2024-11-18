From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xremap: init at 0.8.14
Date: Mon, 18 Nov 2024 18:21:22 +0000
Message-ID: <283278.rc1847058797@nixpkgs.nixlore.dev>
In-Reply-To: <283278.rc1842554523@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev> <283278.rc1842554523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1847058797
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "xremap";
> +  version = "0.8.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "k0kubun";
> +    repo = "xremap";
> +    rev = "v${version}";

Not according to https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub
