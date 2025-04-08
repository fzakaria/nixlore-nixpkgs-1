From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Tue, 08 Apr 2025 15:07:10 +0000
Message-ID: <396518.rc2033412347@nixpkgs.nixlore.dev>
In-Reply-To: <396518.rc2031541668@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.rc2031541668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2033412347
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  libxkbcommon,
> +  nix-update-script,
> +  rustPlatform,
> +  vulkan-loader,
> +  wayland,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

fixed!
