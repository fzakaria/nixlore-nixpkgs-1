From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: use pkgs.autoAddDriverRunpath
Date: Sun, 31 Mar 2024 14:52:21 +0000
Message-ID: <300293.rc1545708671@nixpkgs.nixlore.dev>
In-Reply-To: <300293.rc1545505561@nixpkgs.nixlore.dev>
References: <300293@nixpkgs.nixlore.dev> <300293.rc1545505561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300293#discussion_r1545708671
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucx/default.nix b/pkgs/development/libraries/ucx/default.nix
> @@ -33,10 +34,10 @@ stdenv.mkDerivation rec {
>      autoreconfHook
>      doxygen
>      pkg-config
> +    autoAddDriverRunpath

Unless there's some failure state I can't think of.
