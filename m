From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catspeak: init at 0.4.0
Date: Thu, 08 May 2025 02:17:32 +0000
Message-ID: <404932.rc2078778118@nixpkgs.nixlore.dev>
In-Reply-To: <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev> <404932.patch.c98a2e11a96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932#discussion_r2078778118
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

not required but consider using finalAttrs instead
