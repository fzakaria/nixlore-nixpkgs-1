From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-vlm: init at 0.3.3
Date: Fri, 23 May 2025 11:35:21 +0000
Message-ID: <410121.rc2104403900@nixpkgs.nixlore.dev>
In-Reply-To: <410121.r2864119067@nixpkgs.nixlore.dev>
References: <410121@nixpkgs.nixlore.dev> <410121.r2864119067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410121#discussion_r2104403900
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/dont-fetch-fmt.patch b/pkgs/development/python-modules/mlx/dont-fetch-fmt.patch
> @@ -0,0 +1,18 @@
> [...]
> +
> +-FetchContent_Declare(
> +-  fmt
> +-  GIT_REPOSITORY https://github.com/fmtlib/fmt.git
> +-  GIT_TAG 10.2.1
> +-  EXCLUDE_FROM_ALL)
> +-FetchContent_MakeAvailable(fmt)
> ++find_package(fmt)

Looks good. Perhaps this should be pushed upstream? With a cmake `option`?
