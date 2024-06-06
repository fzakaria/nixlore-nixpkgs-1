From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpwnr: init at untable-2023-12-30, pixelpwner-server: init at 2024-03-13
Date: Thu, 06 Jun 2024 16:21:49 +0000
Message-ID: <314867.rc1629833362@nixpkgs.nixlore.dev>
In-Reply-To: <314867.patch.ce20ec33f37d@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev> <314867.patch.ce20ec33f37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867#discussion_r1629833362
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelpwnr-server/package.nix b/pkgs/by-name/pi/pixelpwnr-server/package.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, rustPlatform, fetchFromGitHub, cmake, freetype, libX11
> +, libXcursor, libXrandr, libXi, libGL, pkg-config }:

While I think it is optional for now, it would be nice to format the file with nixfmt-rfc-style

```
nix run nixpkgs#nixfmt-rfc-style -- pkgs/by-name/pi/pixelpwnr/package.nix
```
