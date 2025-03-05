From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjavis: init at 0.2.1
Date: Wed, 05 Mar 2025 04:32:32 +0000
Message-ID: <386963.rc1980672393@nixpkgs.nixlore.dev>
In-Reply-To: <386963.patch.b3229208ee54@nixpkgs.nixlore.dev>
References: <386963@nixpkgs.nixlore.dev> <386963.patch.b3229208ee54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386963#discussion_r1980672393
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjavis/package.nix b/pkgs/by-name/ni/ninjavis/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +let
> +  ps = python3Packages;
> +in

unnecessary especially since this is used twice
