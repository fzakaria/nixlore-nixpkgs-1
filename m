From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Wed, 24 Jan 2024 13:48:54 +0000
Message-ID: <281858.rc1464941825@nixpkgs.nixlore.dev>
In-Reply-To: <281858.patch.506b21518dfa@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.patch.506b21518dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1464941825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -24,9 +25,6 @@
>  , setuptoolsRustBuildHook
>  }:
>  
> -let
> -  cryptography-vectors = callPackage ./vectors.nix { };
> -in

Also please revert this. I do not want people to use this.
