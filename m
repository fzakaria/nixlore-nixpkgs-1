From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hypridle: init at 0.1.0, hyprlang: 0.3.2 -> 0.4.0
Date: Sun, 18 Feb 2024 18:51:57 +0000
Message-ID: <289630.rc1493824496@nixpkgs.nixlore.dev>
In-Reply-To: <289630.rc1493737155@nixpkgs.nixlore.dev>
References: <289630@nixpkgs.nixlore.dev> <289630.rc1493737155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289630#discussion_r1493824496
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlang/package.nix b/pkgs/by-name/hy/hyprlang/package.nix
> @@ -1,30 +1,32 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
>  }:
> -stdenv.mkDerivation (finalAttrs: {
> +
> +stdenv.mkDerivation rec {

nix-init did this
I used it for both, didn't realize that hyprlang had a package alr
