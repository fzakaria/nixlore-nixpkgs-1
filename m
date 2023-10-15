From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Sun, 15 Oct 2023 07:54:31 +0000
Message-ID: <261138.rc1359806017@nixpkgs.nixlore.dev>
In-Reply-To: <261138.rc1359762241@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.rc1359762241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1359806017
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
> @@ -60,6 +56,8 @@ mkDerivation rec {
>    cmakeFlags = [
>      "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
>      "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
> +    "-DBUILD_KRITA_QT_DESIGNER_PLUGINS=ON"
> +    "-DBUILD_TESTING=OFF"

I pulled these options from [Arch PKGBUILD](https://gitlab.archlinux.org/archlinux/packaging/packages/krita/-/blob/main/PKGBUILD?ref_type=heads#L84). I turned testing back on and running a build to see if it works.
