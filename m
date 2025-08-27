From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 03:17:45 +0000
Message-ID: <306767.rc2302735824@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc2302724943@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc2302724943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2302735824
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  fetchFromGitHub,
> +  SDL2,
> +  cmake,
> +  libGL,
> +  pkg-config,
> +  python3,
> +  zlib,
> +

Most of the packages that include user-defined options often separate them from the dependencies with a newline.
