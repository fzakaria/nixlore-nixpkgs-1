From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Fri, 08 Nov 2024 02:09:52 +0000
Message-ID: <354205.rc1833605980@nixpkgs.nixlore.dev>
In-Reply-To: <354205.patch.872c73caa75e@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.patch.872c73caa75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1833605980
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
> @@ -79,6 +80,13 @@ stdenv.mkDerivation rec {
>      solid
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/lxqt/lxqt-panel/pull/2166.patch";

Upstream made a point release  include this patch
https://github.com/lxqt/lxqt-panel/releases/tag/2.1.1
