From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-fluent: init at 0.4.0-unstable-2024-03-30
Date: Tue, 03 Sep 2024 20:49:04 +0000
Message-ID: <306534.rc1742674945@nixpkgs.nixlore.dev>
In-Reply-To: <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
References: <306534@nixpkgs.nixlore.dev> <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306534#discussion_r1742674945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Reverier-Xu";
> +    repo = "Fluent-fcitx5";
> +    rev = "dc98bc13e8eadabed7530a68706f0a2a0a07340e";
> +    hash = "sha256-d1Y0MUOofBxwyeoXxUzQHrngL1qnL3TMa5DhDki7Pk8=";
> +  };
> +
> +  installPhase = ''

Please consider using something like jdupes instead https://github.com/NixOS/nixpkgs/blob/21576aba43e604a95cc45c25248f39f3989ebe36/pkgs/by-name/fl/fluent-gtk-theme/package.nix#L96
