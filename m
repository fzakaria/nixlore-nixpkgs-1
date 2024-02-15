From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Thu, 15 Feb 2024 23:31:08 +0000
Message-ID: <287497.rc1491791393@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1491754841@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1491754841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1491791393
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cmake
> +    ninja
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +   buildInputs = [
> +    qt6.qtdeclarative
> +    extra-cmake-modules

https://github.com/NixOS/nixpkgs/pull/245900#discussion_r1430618993

> KDE's `extra-cmake-modules` is usually placed into `nativeBuildInputs`. `strictDeps` says that's wrong
