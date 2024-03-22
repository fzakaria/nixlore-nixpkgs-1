From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Fri, 22 Mar 2024 00:09:21 +0000
Message-ID: <287846.rc1534876606@nixpkgs.nixlore.dev>
In-Reply-To: <287846.rc1534791669@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.rc1534791669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1534876606
X-GitHub-Login: mschwaig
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

Done in 9a4f48bb251a2275293a85611a503b46bbdcf9cb.
