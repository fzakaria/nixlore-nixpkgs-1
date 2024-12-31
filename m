From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi-pack: init at 0.3.1
Date: Tue, 31 Dec 2024 09:53:53 +0000
Message-ID: <369397.rc1900022670@nixpkgs.nixlore.dev>
In-Reply-To: <369397.rc1900020329@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev> <369397.rc1900020329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397#discussion_r1900022670
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "pixi-pack";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Quantco";
> +    repo = "pixi-pack";
> +    rev = "refs/tags/v${version}";

This is not a blocker, sorry. We have started transitioning to `tag` even when `updateScript = nix-update-script`.
It will be fine, we can handle those updates manually if needed.
