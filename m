From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhydrogen: init at 0-unstable-2025-04-06 (bbca575b)
Date: Sat, 12 Apr 2025 06:55:57 +0000
Message-ID: <397183.rc2040590796@nixpkgs.nixlore.dev>
In-Reply-To: <397183.rc2038894585@nixpkgs.nixlore.dev>
References: <397183@nixpkgs.nixlore.dev> <397183.rc2038894585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397183#discussion_r2040590796
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhydrogen/package.nix b/pkgs/by-name/li/libhydrogen/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "INCLUDE_INSTALL_DIR=${placeholder "dev"}/include"
> +    "LIBRARY_INSTALL_DIR=${placeholder "out"}/lib"
> +    "PKGCONFIG_INSTALL_DIR=${placeholder "dev"}/lib/pkgconfig"
> +  ];

Did you try this? ^
