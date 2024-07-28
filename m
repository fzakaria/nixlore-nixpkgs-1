From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sun, 28 Jul 2024 21:59:31 +0000
Message-ID: <324452.rc1694344293@nixpkgs.nixlore.dev>
In-Reply-To: <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1694344293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qt5.qtbase
> +    qt5.qtsvg
> +  ];
> +
> +  cmakeFlags = [ "-Wno-dev" ] ++ lib.optionals buildDayZLauncher [ "-DBUILD_DAYZ_LAUNCHER=ON" ];

```suggestion
  cmakeFlags = [ "-Wno-dev" ]
    ++ lib.optionals buildDayZLauncher [ "-DBUILD_DAYZ_LAUNCHER=ON" ];

```
