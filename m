From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Mon, 23 Sep 2024 06:07:25 +0000
Message-ID: <341219.rc1770809843@nixpkgs.nixlore.dev>
In-Reply-To: <341219.rc1770628084@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.rc1770628084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1770809843
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -1,340 +1,124 @@
> -{ lib, stdenv, writeShellScript, buildFHSEnv, steam, mesa-demos-i686
> -, steam-runtime-wrapped, steam-runtime-wrapped-i686 ? null
> -, extraPkgs ? pkgs: [ ] # extra packages to add to targetPkgs
> -, extraLibraries ? pkgs: [ ] # extra packages to add to multiPkgs
> -, extraProfile ? "" # string to append to profile
> -, extraPreBwrapCmds ? "" # extra commands to run before calling bubblewrap (real default is at usage site)

Oops, got lost somewhere in the refactors. I've put it back now.
