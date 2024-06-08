From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 2.1.155 -> 3.10.146
Date: Sat, 08 Jun 2024 09:41:48 +0000
Message-ID: <316368.rc1632001473@nixpkgs.nixlore.dev>
In-Reply-To: <316368.patch.00e6e2df8d6a@nixpkgs.nixlore.dev>
References: <316368@nixpkgs.nixlore.dev> <316368.patch.00e6e2df8d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316368#discussion_r1632001473
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
> @@ -1,49 +1,49 @@
> -{ stdenv, buildGoModule, fetchFromGitHub, lib, installShellFiles }:
> +{ stdenv, buildGoModule, fetchFromGitHub, lib, nix-update-script, go }:
>  
>  buildGoModule rec {
>    pname = "jx";
> -  version = "2.1.155";
> +  version = "3.10.144";

You might want to bump to the freshly released 3.10.146, it looks like it includes a grpc upgrade.

https://github.com/jenkins-x/jx/releases/tag/v3.10.146
