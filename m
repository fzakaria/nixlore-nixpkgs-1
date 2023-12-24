From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.4.1 -> 1.4.2
Date: Sun, 24 Dec 2023 15:49:12 +0000
Message-ID: <276409.rc1435847469@nixpkgs.nixlore.dev>
In-Reply-To: <276409.rc1435753997@nixpkgs.nixlore.dev>
References: <276409@nixpkgs.nixlore.dev> <276409.rc1435753997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276409#discussion_r1435847469
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
> @@ -61,18 +69,15 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    ] ++ propagatedBuildInputs ++ [
>        gawk
>        kmod
>        lxc
>        util-linux
> -      xclip
> -    ]}"
> +      wl-clipboard

Apparently XWayland gave me a false sense of security...  Clipboard support now works without issue on Weston.
