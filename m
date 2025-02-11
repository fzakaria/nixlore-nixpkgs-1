From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch: init at 1.0-unstable-2023-09-08
Date: Tue, 11 Feb 2025 20:52:44 +0000
Message-ID: <380714.rc1951585725@nixpkgs.nixlore.dev>
In-Reply-To: <380714.patch.f0e6d1f1825d@nixpkgs.nixlore.dev>
References: <380714@nixpkgs.nixlore.dev> <380714.patch.f0e6d1f1825d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380714#discussion_r1951585725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchFromGitLab,
> +  SDL2,
> +  xorg,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "anarch";
> +  version = "1.0-unstable-2025-02-09";

This should be the date of the commit.
