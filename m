From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.oryx: init at 0.2.7
Date: Mon, 30 Sep 2024 09:15:28 +0000
Message-ID: <345450.rc1780727440@nixpkgs.nixlore.dev>
In-Reply-To: <345450.rc1780708219@nixpkgs.nixlore.dev>
References: <345450@nixpkgs.nixlore.dev> <345450.rc1780708219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345450#discussion_r1780727440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inference-gym/default.nix b/pkgs/development/python-modules/inference-gym/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # The package does not ship any test.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Oryx is a library for probabilistic programming and deep learning built on top of Jax";
> +    homepage = "https://github.com/jax-ml/oryx";
> +    changelog = "https://github.com/jax-ml/oryx/releases/tag/v${version}";

Oopsie, fixed.
