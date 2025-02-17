From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Mon, 17 Feb 2025 22:19:05 +0000
Message-ID: <334984.rc1958818220@nixpkgs.nixlore.dev>
In-Reply-To: <334984.rc1930495034@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.rc1930495034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1958818220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./nix-plugin.patch ];
> +
> +  extraNativeBuildInputs = [ kpackage pkg-config ];
> +
> +  extraBuildInputs = [ extra-cmake-modules libplasma lz4 mpv ];

nativeBuildINputs is for PATH.
