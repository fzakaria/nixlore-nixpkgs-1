From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neargye-semver: init at 0.3.1
Date: Sat, 26 Apr 2025 11:27:37 +0000
Message-ID: <393018.rc2061265343@nixpkgs.nixlore.dev>
In-Reply-To: <393018.rc2059946728@nixpkgs.nixlore.dev>
References: <393018@nixpkgs.nixlore.dev> <393018.rc2059946728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393018#discussion_r2061265343
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neargye-semver/package.nix b/pkgs/by-name/ne/neargye-semver/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [ ];
> +
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release") ];

Yeah you are right!

```
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/share/doc/semver -DCMAKE_INSTALL_INFODIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/ii75mhh7sxl11167m1b86p0qrjsjyjmd-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/69ka8993f05d063z5s5xd3pf76ywqq8s-neargye-semver-0.3.1
...
Install the project...
-- Install configuration: "Release"
```
