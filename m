From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] LXQt: update to version 2.0.0
Date: Thu, 18 Apr 2024 19:14:36 +0000
Message-ID: <305107.rc1571248281@nixpkgs.nixlore.dev>
In-Reply-To: <305107.patch.e3198ab71fe6@nixpkgs.nixlore.dev>
References: <305107@nixpkgs.nixlore.dev> <305107.patch.e3198ab71fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305107#discussion_r1571248281
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/qlipper/default.nix b/pkgs/desktops/lxqt/qlipper/default.nix
> @@ -1,13 +1,13 @@
> [...]
>  , cmake
>  , qtbase
>  , qttools
>  , gitUpdater
>  }:
>  
> -mkDerivation rec {
> +stdenv.mkDerivation rec {

Also here.
