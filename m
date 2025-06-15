From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Sun, 15 Jun 2025 01:59:04 +0000
Message-ID: <416762.rc2147400228@nixpkgs.nixlore.dev>
In-Reply-To: <416762.patch.c9be4e509ea3@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.patch.c9be4e509ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2147400228
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
> @@ -25,29 +36,98 @@
> [...]
> +
> +    build-system = [
> +      pdm-backend
> +    ];
> +
> +    dependencies = [
> +      black
> +      mypy

Please remove these non functional dependencies.
