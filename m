From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Fri, 12 Jul 2024 15:01:42 +0000
Message-ID: <318034.rc1676070865@nixpkgs.nixlore.dev>
In-Reply-To: <318034.rc1675595407@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev> <318034.rc1675595407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#discussion_r1676070865
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -81,6 +81,13 @@ python3.pkgs.buildPythonApplication rec {
>        url = "https://github.com/mesonbuild/meson/commit/c21b886ba8a60cce7fa56e4be40bd7547129fb00.patch";
>        hash = "sha256-uSilNuSx9yd1cxs0XVLcLw4MOXEd2uIe2g+wk+SBqeU=";
>      })
> +
> +    # Fix meson's detection for zig's linker
> +    (fetchpatch {
> +      name = "linker-support-zig-cc.patch";
> +      url = "https://github.com/mesonbuild/meson/pull/12293.patch";

Done
