From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: Update Cmake setup hook docs about NIXPKGS_CMAKE_PREFIX_PATH
Date: Fri, 04 Jul 2025 17:06:46 +0000
Message-ID: <392395.rc2185800023@nixpkgs.nixlore.dev>
In-Reply-To: <392395.patch.82f3d9b239f3@nixpkgs.nixlore.dev>
References: <392395@nixpkgs.nixlore.dev> <392395.patch.82f3d9b239f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392395#discussion_r2185800023
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
> @@ -5,7 +5,7 @@ Overrides the default configure phase to run the CMake command.
>  By default, we use the Make generator of CMake.
>  But when Ninja is also available as a `nativeBuildInput`, this setup hook will detect that and use the ninja generator.
>  
> -Dependencies are added automatically to `CMAKE_PREFIX_PATH` so that packages are correctly detected by CMake.
> +Nix patches CMake to make CMake accept an environment variable `NIXPKGS_CMAKE_PREFIX_PATH` which is similar to `CMAKE_PREFIX_PATH`. Dependencies are added automatically to `NIXPKGS_CMAKE_PREFIX_PATH` so that packages are correctly detected by CMake.

We have a "one sentence per line" rule:

```suggestion
Nix patches CMake to make CMake accept an environment variable `NIXPKGS_CMAKE_PREFIX_PATH` which is similar to `CMAKE_PREFIX_PATH`.
Dependencies are added automatically to `NIXPKGS_CMAKE_PREFIX_PATH` so that packages are correctly detected by CMake.
```
