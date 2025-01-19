From: "GKHWB" <GKHWB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-tui: init at v1.0.5
Date: Sun, 19 Jan 2025 05:20:43 +0000
Message-ID: <374176.rc1921419959@nixpkgs.nixlore.dev>
In-Reply-To: <374176.rc1921136932@nixpkgs.nixlore.dev>
References: <374176@nixpkgs.nixlore.dev> <374176.rc1921136932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374176#discussion_r1921419959
X-GitHub-Login: GKHWB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  mpv,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "jellyfin-tui";
> +  version = "v1.0.5";

Removed the v from version and concatenated v with version in the fetcher itself, not sure if that's the proper way to do it though.
