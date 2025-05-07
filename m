From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:21:35 +0000
Message-ID: <404903.rc2077751536@nixpkgs.nixlore.dev>
In-Reply-To: <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev> <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#discussion_r2077751536
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, go }:

please format the code with `nix fmt` to make github action happy
