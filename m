From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Wed, 25 Oct 2023 13:56:36 +0000
Message-ID: <263319.rc1371809406@nixpkgs.nixlore.dev>
In-Reply-To: <263319.rc1371614119@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.rc1371614119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1371809406
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-material-color/package.nix b/pkgs/by-name/fc/fcitx5-material-color/package.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

learned new things, thx
