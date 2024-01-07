From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-fonts: init at 1.0.3
Date: Sun, 07 Jan 2024 15:49:23 +0000
Message-ID: <279387.rc1444028787@nixpkgs.nixlore.dev>
In-Reply-To: <279387.rc1444026442@nixpkgs.nixlore.dev>
References: <279387@nixpkgs.nixlore.dev> <279387.rc1444026442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279387#discussion_r1444028787
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-fonts/default.nix b/pkgs/data/fonts/apple-fonts/default.nix
> @@ -0,0 +1,70 @@
> +{ lib, stdenv, fetchurl, unzip, p7zip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "apple-fonts";
> +  version = "1.0.3";

it's coming from the AUR package they have maintained, wasn't sure how this would be, so i just kept the same value
