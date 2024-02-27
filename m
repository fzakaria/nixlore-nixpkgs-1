From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: init at 0.1.0
Date: Tue, 27 Feb 2024 09:43:48 +0000
Message-ID: <290344.rc1503937849@nixpkgs.nixlore.dev>
In-Reply-To: <290344.patch.051c623791f6@nixpkgs.nixlore.dev>
References: <290344@nixpkgs.nixlore.dev> <290344.patch.051c623791f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290344#discussion_r1503937849
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    cairo
> +    expat
> +    fribidi

Do we really need newly added dependencies?
https://github.com/NixOS/nixpkgs/compare/49a602507d060275a65a5233c36af097bea7ae66..051c623791f67f362b1fb538ca749e9135840a58
