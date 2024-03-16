From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dcgm: 3.2.5 -> 3.3.5, etc.
Date: Sat, 16 Mar 2024 00:09:01 +0000
Message-ID: <292459.rc1526979240@nixpkgs.nixlore.dev>
In-Reply-To: <292459.rc1526979061@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev> <292459.rc1526979061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459#discussion_r1526979240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -85,13 +77,13 @@ let
>  # C.f. https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/dcgmbuild/build.sh#L22
>  in gcc11Stdenv.mkDerivation rec {

This translates into `useLibsFrom stdenv gcc11Stdenv`
