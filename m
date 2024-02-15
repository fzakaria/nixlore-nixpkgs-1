From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Thu, 15 Feb 2024 22:46:47 +0000
Message-ID: <287497.rc1491754841@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1491754841
X-GitHub-Login: SuperSandro2000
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

extra-cmake-modules goes to nativeBuildInputs in my experience
