From: "BCNelson" <BCNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdns-reflector: init at unstable-2023-09-15
Date: Tue, 27 Feb 2024 03:28:31 +0000
Message-ID: <291303.rc1503588067@nixpkgs.nixlore.dev>
In-Reply-To: <291303.rc1503580338@nixpkgs.nixlore.dev>
References: <291303@nixpkgs.nixlore.dev> <291303.rc1503580338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291303#discussion_r1503588067
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdns-reflector/package.nix b/pkgs/by-name/md/mdns-reflector/package.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, unstableGitUpdater, cmake, lib }: stdenv.mkDerivation rec {
> +  pname = "mdns-reflector";
> +  version = "unstable-2023-09-15";

This is not how unstableGitUpdater create the version numbers. If it is problem then unstableGitUpdater should be changed but I don't think that this is the PR for that. I'm happy to change the way that unstableGitUpdater works but would like to do that is another PR
