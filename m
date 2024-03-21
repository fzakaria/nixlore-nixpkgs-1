From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Thu, 21 Mar 2024 22:57:52 +0000
Message-ID: <287846.rc1534791669@nixpkgs.nixlore.dev>
In-Reply-To: <287846.patch.9a4f48bb251a@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.patch.9a4f48bb251a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1534791669
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +  ];
> +
> +  patches = [
> +    ./add-missing-operators.patch
> +    ./static-functions.patch

Are these somewhere public? Does `fetchpatch` work for them?
