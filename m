From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 22:17:42 +0000
Message-ID: <360310.rc1868437451@nixpkgs.nixlore.dev>
In-Reply-To: <360310.r2476835558@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.r2476835558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868437451
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmake-build-extension/default.nix b/pkgs/development/python-modules/cmake-build-extension/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "cmake_build_extension" ];
> +  doPythonRuntimeDepsCheck = false;
> +
> +  meta = {
> +    description = "Setuptools extension to build and package CMake projects";
> +    homepage = "https://github.com/diegoferigo/cmake-build-extension";

```suggestion
    homepage = "https://github.com/diegoferigo/cmake-build-extension";
    changelog = "https://github.com/diegoferigo/cmake-build-extension/releases/tag/v${version}";
```
