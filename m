From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.14.17 -> 3.0.12
Date: Thu, 04 Jul 2024 16:37:49 +0000
Message-ID: <324551.rc1665907921@nixpkgs.nixlore.dev>
In-Reply-To: <324551.rc1665898923@nixpkgs.nixlore.dev>
References: <324551@nixpkgs.nixlore.dev> <324551.rc1665898923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324551#discussion_r1665907921
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
> @@ -16,9 +16,9 @@ let
> [...]
>      url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}${suffix}";
>      sha256 = {
> -      x86_64-linux = "sha256-u4wEchyljurmwVZsRnmUBITZUR6SxDxyGczZjXNsJkg=";
> -      x86_64-darwin = "sha256-KjNwAnJZGX/DvHDPw15vGlSbJ47s6YT59EalARt1mx4=";
> -      aarch64-darwin = "sha256-OYpsHPI+7riMVNAp2JpBlmdFdJUSNqNvBmeYHDw6yzY=";
> +      x86_64-linux = "sha256-vMz+ZeBHP+9Ugy8KO8lbp8zqC8VHtf1TWw10YytQFSs=";
> +      x86_64-darwin = "";
> +      aarch64-darwin = "";

Yup, already saw that. Now just waiting for `x86_64-darwin`, and ideally people with that architectures reporting back that it works for them, since I can only test `x86_64-linux`.
