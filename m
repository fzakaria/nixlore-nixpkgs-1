From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panvimdoc: init at 4.0.1
Date: Sun, 23 Jun 2024 09:47:43 +0000
Message-ID: <321839.rc1650032264@nixpkgs.nixlore.dev>
In-Reply-To: <321839.rc1649836197@nixpkgs.nixlore.dev>
References: <321839@nixpkgs.nixlore.dev> <321839.rc1649836197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321839#discussion_r1650032264
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  pandoc,
> +  vim,
> +  neovim-unwrapped,

https://github.com/kdheepak/panvimdoc/blob/69d9529e2a0ed53b1ba6dc56f471bf263af71042/Dockerfile#L3
