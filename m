From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrml2scad: init at 2023-02-06
Date: Thu, 21 Aug 2025 09:11:29 +0000
Message-ID: <390645.rc2290424760@nixpkgs.nixlore.dev>
In-Reply-To: <390645.rc2290417056@nixpkgs.nixlore.dev>
References: <390645@nixpkgs.nixlore.dev> <390645.rc2290417056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390645#discussion_r2290424760
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrml2scad/package.nix b/pkgs/by-name/vr/vrml2scad/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "vrml2scad";
> +  version = "2023-02-06";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
