From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Update LXQt to version 2.1.0
Date: Fri, 08 Nov 2024 03:02:04 +0000
Message-ID: <354205.rc1833636482@nixpkgs.nixlore.dev>
In-Reply-To: <354205.rc1833605980@nixpkgs.nixlore.dev>
References: <354205@nixpkgs.nixlore.dev> <354205.rc1833605980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354205#discussion_r1833636482
X-GitHub-Login: romildo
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

Updated.
