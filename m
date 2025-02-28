From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Fri, 28 Feb 2025 09:30:14 +0000
Message-ID: <357431.rc1975094606@nixpkgs.nixlore.dev>
In-Reply-To: <357431@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1975094606
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler/package.nix b/pkgs/by-name/fa/factorio_achievement_enabler/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fae_linux";

Usually pname would be equal to the package name (`factorio_achievement_enabler`). The commit message must reference the package name.
