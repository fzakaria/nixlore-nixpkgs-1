From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddcci-plasmoid: init at 0.1.10
Date: Fri, 26 Jan 2024 10:04:37 +0000
Message-ID: <283006.rc1467447625@nixpkgs.nixlore.dev>
In-Reply-To: <283006.r1845416506@nixpkgs.nixlore.dev>
References: <283006@nixpkgs.nixlore.dev> <283006.r1845416506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283006#discussion_r1467447625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasmoids/ddcci-plasmoid/default.nix b/pkgs/desktops/plasma-5/plasmoids/ddcci-plasmoid/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, callPackage
> +}:
> +let
> +  ddcci-plasmoid-backend = callPackage ./ddcci-plasmoid-backend { };
> +in

We should move that to toplevel
