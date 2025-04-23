From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Wed, 23 Apr 2025 11:11:51 +0000
Message-ID: <400606.rc2055820329@nixpkgs.nixlore.dev>
In-Reply-To: <400606.rc2055810319@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev> <400606.rc2055810319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#discussion_r2055820329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cmake
> +    doxygen
> +    graphviz
> +    pkg-config
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_TESTING" false)

Ok, could you insert a comment with the build or runtime error then?

Otherwise, this seems ready to merge.
