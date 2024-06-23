From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmesh: init at 11.0.0
Date: Sun, 23 Jun 2024 05:06:06 +0000
Message-ID: <321893.rc1649905879@nixpkgs.nixlore.dev>
In-Reply-To: <321893.patch.fa77462ae9f9@nixpkgs.nixlore.dev>
References: <321893@nixpkgs.nixlore.dev> <321893.patch.fa77462ae9f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321893#discussion_r1649905879
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmesh/package.nix b/pkgs/by-name/op/openmesh/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitLab,
> +  cmake,
> +  ...
> +}:
> +
> +stdenv.mkDerivation rec {

You can wrap with `finalAttrs:` instead of using `rec` and then access version via `finalAttrs.version`.
