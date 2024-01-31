From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronutils: init at 1.10
Date: Wed, 31 Jan 2024 14:04:03 +0000
Message-ID: <279001.rc1472871178@nixpkgs.nixlore.dev>
In-Reply-To: <279001.patch.3695cacfc5e8@nixpkgs.nixlore.dev>
References: <279001@nixpkgs.nixlore.dev> <279001.patch.3695cacfc5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279001#discussion_r1472871178
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronutils/package.nix b/pkgs/by-name/cr/cronutils/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

Can we use the `finalAttrs` pattern here?
