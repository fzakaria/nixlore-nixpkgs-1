From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: Remove Qt dependency
Date: Sun, 30 Jun 2024 16:20:15 +0000
Message-ID: <306407.rc1660210443@nixpkgs.nixlore.dev>
In-Reply-To: <306407.patch.45c85e2b1d6d@nixpkgs.nixlore.dev>
References: <306407@nixpkgs.nixlore.dev> <306407.patch.45c85e2b1d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306407#discussion_r1660210443
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -41,43 +45,33 @@ mkDerivation rec {
> [...]
> +      desktop-file-utils
> +      scons
> +      pkg-config
> +      which
> +    ]
> +    ++ lib.optionals withMixer [
> +      python
> +      python3.pkgs.pyqt5

Is it actually necessary here and not just in withPackages?
