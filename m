From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] LXQt: update to version 2.0.0
Date: Thu, 18 Apr 2024 20:58:38 +0000
Message-ID: <305107.rc1571372308@nixpkgs.nixlore.dev>
In-Reply-To: <305107.rc1571247995@nixpkgs.nixlore.dev>
References: <305107@nixpkgs.nixlore.dev> <305107.rc1571247995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305107#discussion_r1571372308
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/compton-conf/default.nix b/pkgs/desktops/lxqt/compton-conf/default.nix
> @@ -11,7 +10,7 @@
>  , gitUpdater
>  }:
>  
> -mkDerivation rec {
> +stdenv.mkDerivation rec {

Added.
