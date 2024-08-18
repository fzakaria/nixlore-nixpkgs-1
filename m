From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parselmouth: init at 0.4.4
Date: Sun, 18 Aug 2024 12:47:42 +0000
Message-ID: <334636.rc1720969590@nixpkgs.nixlore.dev>
In-Reply-To: <334636.patch.8ce5fdc45aed@nixpkgs.nixlore.dev>
References: <334636@nixpkgs.nixlore.dev> <334636.patch.8ce5fdc45aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334636#discussion_r1720969590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  configurePhase = ''
> +    export MAKEFLAGS=-j$NIX_BUILD_CORES
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +

```suggestion

  build-system = [
    cmake
    scikit-build
    setuptools
  ];

```
