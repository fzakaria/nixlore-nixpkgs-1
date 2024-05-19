From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.12.1+402 -> 2024.04.1+738
Date: Sun, 19 May 2024 23:29:37 +0000
Message-ID: <310127.rc1606123892@nixpkgs.nixlore.dev>
In-Reply-To: <310127.r2065166814@nixpkgs.nixlore.dev>
References: <310127@nixpkgs.nixlore.dev> <310127.r2065166814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310127#discussion_r1606123892
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/use-system-yaml-cpp.patch b/pkgs/applications/editors/rstudio/use-system-yaml-cpp.patch
> @@ -0,0 +1,34 @@
> [...]
> +-else()
> +-   # NOTE: defines the following CMake variables:
> +-   # - YAML_CPP_INCLUDE_DIR
> +-   # - YAML_CPP_LIBRARIES
> +-   find_package(yaml-cpp REQUIRED)
> + endif()
> + 
> + if(yaml-cpp_FOUND AND NOT YAML_CPP_LIBRARIES)

Fetch the patch from the rstudio repository with `fetchPatch` instead of checking the content into this repo.
