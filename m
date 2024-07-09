From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nn: init at 2.0.8-unstable-2024-04-08
Date: Tue, 09 Jul 2024 04:22:24 +0000
Message-ID: <325507.rc1669667400@nixpkgs.nixlore.dev>
In-Reply-To: <325507.patch.c19f4c52582c@nixpkgs.nixlore.dev>
References: <325507@nixpkgs.nixlore.dev> <325507.patch.c19f4c52582c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325507#discussion_r1669667400
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nn/package.nix b/pkgs/by-name/nn/nn/package.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +stdenv.mkDerivation rec {

using `rec`ursion is discouraged, use `finalAttrs` instead
