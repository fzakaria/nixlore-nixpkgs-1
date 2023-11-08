From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtree: init at unstable-2023-11-04
Date: Wed, 08 Nov 2023 14:21:41 +0000
Message-ID: <264471.rc1386698874@nixpkgs.nixlore.dev>
In-Reply-To: <264471.patch.70fe9c165ee6@nixpkgs.nixlore.dev>
References: <264471@nixpkgs.nixlore.dev> <264471.patch.70fe9c165ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264471#discussion_r1386698874
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memtree/package.nix b/pkgs/by-name/me/memtree/package.nix
> @@ -0,0 +1,51 @@
> +{ lib
> +, callPackage
> +, fetchFromGitHub
> +, nix-update-script
> +, python3Packages
> +, ... }:

this is not necesarry
