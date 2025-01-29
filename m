From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-easyfocus: 0.2.0 -> 0.2.0-unstable-2025-01-15
Date: Wed, 29 Jan 2025 08:32:55 +0000
Message-ID: <374002.rc1933458407@nixpkgs.nixlore.dev>
In-Reply-To: <374002.patch.8a46507b9d42@nixpkgs.nixlore.dev>
References: <374002@nixpkgs.nixlore.dev> <374002.patch.8a46507b9d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374002#discussion_r1933458407
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-easyfocus/package.nix b/pkgs/by-name/sw/sway-easyfocus/package.nix
> @@ -15,16 +15,17 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "sway-easyfocus";
> -  version = "0.2.0";
> +  version = "0.2.0-unstable-2025-01-15";

Why move to unstable?  If there's a feature you need we can get upstream to make another release.  Also see my comment about window swapping being part of 0.2.0.
