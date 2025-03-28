From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] touche-driver: init at 0.1.2
Date: Fri, 28 Mar 2025 01:06:00 +0000
Message-ID: <385125.rc2017775949@nixpkgs.nixlore.dev>
In-Reply-To: <385125.patch.e4017178521b@nixpkgs.nixlore.dev>
References: <385125@nixpkgs.nixlore.dev> <385125.patch.e4017178521b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385125#discussion_r2017775949
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche-driver/package.nix b/pkgs/by-name/to/touche-driver/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  rustPlatform,
> +  lib,
> +  fetchFromGitHub,
> +  pkg-config,
> +  systemd,
> +}:
> +rustPlatform.buildRustPackage rec {

using finalAttrs makes it easier to override
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
