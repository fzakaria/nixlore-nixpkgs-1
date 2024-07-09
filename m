From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nn: init at 2.0.8-unstable-2024-04-08
Date: Tue, 09 Jul 2024 04:26:31 +0000
Message-ID: <325507.rc1669672816@nixpkgs.nixlore.dev>
In-Reply-To: <325507.patch.c19f4c52582c@nixpkgs.nixlore.dev>
References: <325507@nixpkgs.nixlore.dev> <325507.patch.c19f4c52582c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325507#discussion_r1669672816
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nn/package.nix b/pkgs/by-name/nn/nn/package.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  name = "nn";
> +  version = "1.85.0";

1.85.0 is the "last official release", released in 2015, 9 years ago.

Looks like there is a [recent release](https://github.com/sakov/nn-c/commit/8e9ce3f39b8d0ae034215be19c8688bdb285aa8a), though, it's not tagged, can we use that?
