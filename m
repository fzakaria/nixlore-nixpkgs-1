From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Thu, 01 May 2025 11:16:01 +0000
Message-ID: <389933.rc2070163638@nixpkgs.nixlore.dev>
In-Reply-To: <389933.patch.eebe42d6ba0b@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.patch.eebe42d6ba0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r2070163638
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  meson,
> +  ninja,
> +  rustc,
> +  cargo,
> +  libclang,
> +  clang,

libclang and clang not used
