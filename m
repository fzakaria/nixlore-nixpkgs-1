From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Fri, 16 Aug 2024 13:38:10 +0000
Message-ID: <334984.rc1719857182@nixpkgs.nixlore.dev>
In-Reply-To: <334984.patch.526197eff987@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev> <334984.patch.526197eff987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#discussion_r1719857182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "qt6";
> +
> +  src = fetchFromGitHub {
> +    owner = "catsout";
> +    repo = "wallpaper-engine-kde-plugin";
> +    rev = "1e604105c586c7938c5b2c19e3dc8677b2eb4bb4";
> +    hash = "sha256-bKGQxyS8gUi+37lODLVHphMoQwLKZt/hpSjR5MN+5GA=";
> +    fetchSubmodules = true;

Why not use system dependencies? https://github.com/catsout/wallpaper-engine-kde-plugin/blob/main/.gitmodules
