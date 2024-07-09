From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypre: init at 2.31.0
Date: Tue, 09 Jul 2024 04:31:21 +0000
Message-ID: <325496.rc1669677902@nixpkgs.nixlore.dev>
In-Reply-To: <325496.patch.4d4223abc265@nixpkgs.nixlore.dev>
References: <325496@nixpkgs.nixlore.dev> <325496.patch.4d4223abc265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325496#discussion_r1669677902
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypre/package.nix b/pkgs/by-name/hy/hypre/package.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitHub, mpi }:
> +
> +stdenv.mkDerivation rec {

using `rec`ursion is discouraged, use `finalAttrs` instead
