From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Sat, 29 Mar 2025 04:27:49 +0000
Message-ID: <387127.rc2019700036@nixpkgs.nixlore.dev>
In-Reply-To: <387127.rc2017761007@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.rc2017761007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2019700036
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkgs,

instead of using pkgs you can get each package directly like this:
```
{
  fetchFromGitHub,
  rustPlatform,
  pkg-config,
  zstd,
  OVMF,
  qemu,
  qemu-utils,
  openssl,
  lib,
}:
```
