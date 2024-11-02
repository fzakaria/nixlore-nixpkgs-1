From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fna3d: init at 24.11
Date: Sat, 02 Nov 2024 15:30:52 +0000
Message-ID: <266200.rc1826588784@nixpkgs.nixlore.dev>
In-Reply-To: <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
References: <266200@nixpkgs.nixlore.dev> <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266200#discussion_r1826588784
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, SDL2
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "fna3d";
> +  version = "23.11";

Latest version is 24.11
