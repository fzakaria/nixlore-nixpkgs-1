From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Thu, 30 Nov 2023 01:37:33 +0000
Message-ID: <269475.rc1410056350@nixpkgs.nixlore.dev>
In-Reply-To: <269475.rc1404740902@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev> <269475.rc1404740902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#discussion_r1410056350
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/add-driver-runpath/default.nix b/pkgs/build-support/add-driver-runpath/default.nix
> @@ -0,0 +1,14 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation {
> +  name = "add-driver-runpath";
> +
> +  # Named "opengl-driver" for legacy reasons, but it is the path to
> +  # hardware drivers installed by NixOS

I think both are great initiatives -- I'm a fan!
