From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 04:21:01 +0000
Message-ID: <301890.rc1554812770@nixpkgs.nixlore.dev>
In-Reply-To: <301890.patch.0cd4466c2521@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev> <301890.patch.0cd4466c2521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#discussion_r1554812770
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldproxy/package.nix b/pkgs/by-name/ld/ldproxy/package.nix
> @@ -0,0 +1,36 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev, stdenv }:

`stdenv` is unused
```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev }:
```
