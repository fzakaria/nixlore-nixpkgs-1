From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikoplay: init at 1.0.3
Date: Sat, 23 Nov 2024 06:21:01 +0000
Message-ID: <354929.rc1855130910@nixpkgs.nixlore.dev>
In-Reply-To: <354929.rc1853442592@nixpkgs.nixlore.dev>
References: <354929@nixpkgs.nixlore.dev> <354929.rc1853442592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354929#discussion_r1855130910
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikoplay/qhttpengine.nix b/pkgs/by-name/ki/kikoplay/qhttpengine.nix
> @@ -0,0 +1,31 @@
> +{
> +  fetchFromGitHub,
> +  stdenv,
> +  lib,
> +  cmake,
> +  qt5,
> +}:
> +stdenv.mkDerivation rec {

The `qhttpengine` package hasn't had an update over the last 6 years. It should not be used in any other package than KikoPlay.
