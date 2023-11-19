From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt: 0.5.0 -> 0.6.0
Date: Sun, 19 Nov 2023 02:10:53 +0000
Message-ID: <268392.rc1398308658@nixpkgs.nixlore.dev>
In-Reply-To: <268392.patch.f9a64f4a0635@nixpkgs.nixlore.dev>
References: <268392@nixpkgs.nixlore.dev> <268392.patch.f9a64f4a0635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268392#discussion_r1398308658
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -214456,8 +214456,8 @@ self: {
>       }:
>       mkDerivation {
>         pname = "nixfmt";
> -       version = "0.5.0";
> -       sha256 = "0rxi8zrd2xr72w673nvgnhb0g3r7rssc1ahlhz8rmdpc6c1a82wl";
> +       version = "0.6.0";
> +       sha256 = "XwJ2A1Hzg4pznlWhxm1heCvinJgfBC5ZCTcaLC5D70k=";

@SebTM Thanks for looking into this.

This file is actually automatically-generated, so any manual changes will get blown away.

`nixfmt` has already been updated to 0.6.0 in https://github.com/NixOS/nixpkgs/pull/266650, so it will be available in `master` when that PR is merged in.
