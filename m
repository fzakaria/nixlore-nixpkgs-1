From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-panel-colorizer: init at 0.5.2
Date: Sun, 28 Jul 2024 23:52:52 +0000
Message-ID: <329669.rc1694363669@nixpkgs.nixlore.dev>
In-Reply-To: <329669.rc1694358644@nixpkgs.nixlore.dev>
References: <329669@nixpkgs.nixlore.dev> <329669.rc1694358644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329669#discussion_r1694363669
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-+JweNB+zjbXh6Htyvu2vgogAr5Fl5wDPCpm6GV18NJ0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    kdePackages.extra-cmake-modules
> +    kdePackages.plasma-desktop

plasma-desktop is only needed for building, assuming that the user is already using kde plasma
