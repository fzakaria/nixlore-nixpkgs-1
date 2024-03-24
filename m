From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 00:20:08 +0000
Message-ID: <298451.rc1536712526@nixpkgs.nixlore.dev>
In-Reply-To: <298451.patch.f528df9f3763@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.patch.f528df9f3763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536712526
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, fetchFromGitHub
> +, rocmUpdateScript
> +, cmake
> +, rocm-cmake
> +, clr
> +, rocrand
> +, gtest
> +, gbenchmark

this is not used
