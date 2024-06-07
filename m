From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 01:48:23 +0000
Message-ID: <317772.rc1630518261@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630515923@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630515923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630518261
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -5,10 +5,6 @@
>  
>    outputs = { self }:
>      let
> -      jobs = import ./pkgs/top-level/release.nix {
> -        nixpkgs = self;
> -      };

Woops, well that is fixed. I did the same for the other occurrence.
