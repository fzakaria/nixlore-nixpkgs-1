From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Sat, 01 Jun 2024 20:32:18 +0000
Message-ID: <316496.rc1623278064@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#discussion_r1623278064
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson_201601w/default.nix b/pkgs/misc/drivers/epson_201601w/default.nix
> @@ -0,0 +1,73 @@
> +{ lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:

They should be like this
```
{
  lib,
  stdenv,
and so on
}:
```
By this, it's easier to see what has been change over time.
Use [nixfmt-rfc-style](https://search.nixos.org/packages?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style) to format the code.
