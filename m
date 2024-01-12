From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pio: init at 0.4.0
Date: Fri, 12 Jan 2024 22:24:14 +0000
Message-ID: <280590.rc1450979766@nixpkgs.nixlore.dev>
In-Reply-To: <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
References: <280590@nixpkgs.nixlore.dev> <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280590#discussion_r1450979766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pio/package.nix b/pkgs/by-name/pi/pio/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchFromGitHub, stdenv }:
> +rustPlatform.buildRustPackage rec {

```suggestion
{ lib, rustPlatform, fetchFromGitHub, stdenv }:

rustPlatform.buildRustPackage rec {
```
