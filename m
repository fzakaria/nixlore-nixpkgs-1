From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: update to 4.7.0, drop all the old versions
Date: Tue, 02 Jul 2024 07:15:44 +0000
Message-ID: <323822.rc1661962293@nixpkgs.nixlore.dev>
In-Reply-To: <323822.rc1661651792@nixpkgs.nixlore.dev>
References: <323822@nixpkgs.nixlore.dev> <323822.rc1661651792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323822#discussion_r1661962293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/default.nix b/pkgs/development/tools/build-managers/scons/default.nix
> @@ -1,28 +1,27 @@
>  { lib, fetchFromGitHub, python3 }:
> -
> -let
> +python3.pkgs.buildPythonApplication rec {

1. No
2. Yes
