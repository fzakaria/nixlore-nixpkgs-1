From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 18:39:53 +0000
Message-ID: <410209.rc2143394763@nixpkgs.nixlore.dev>
In-Reply-To: <410209.patch.f3edfab1bcc1@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev> <410209.patch.f3edfab1bcc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#discussion_r2143394763
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/darwin-build-fixes.patch b/pkgs/development/python-modules/mlx/darwin-build-fixes.patch
> @@ -0,0 +1,15 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index ab8aea44..9e1b06f4 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -100,9 +100,7 @@ elseif(MLX_BUILD_METAL)
> +   endif()
> + 
> +   # Throw an error if xcrun not found

```suggestion
```
Optional suggestion. I don't think we need this comment anymore.
