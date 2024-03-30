From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 22:29:37 +0000
Message-ID: <300293.rc1545505561@nixpkgs.nixlore.dev>
In-Reply-To: <300293.patch.89a0e10340a1@nixpkgs.nixlore.dev>
References: <300293@nixpkgs.nixlore.dev> <300293.patch.89a0e10340a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300293#discussion_r1545505561
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -33,10 +34,10 @@ stdenv.mkDerivation rec {
>      autoreconfHook
>      doxygen
>      pkg-config
> +    autoAddDriverRunpath

Do we maybe keep it in optionals? Otherwise we might as well make stdenv always add the impure drivers runpath without any hooks
