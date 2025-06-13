From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 04:44:51 +0000
Message-ID: <416311.rc2144193353@nixpkgs.nixlore.dev>
In-Reply-To: <416311.rc2144152668@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.rc2144152668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144193353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtdeclarative
> +    qt6.qtsvg
> +    qt6.qtwayland
> +    wayland
> +    libdrm
> +    libgbm
> +    breakpad

> Its a static library, that can go in nativeBuildInputs. My bad.

Do you actually know what does `nativeBuildInputs` mean?

https://nixos.org/manual/nixpkgs/unstable/#variables-specifying-dependencies
