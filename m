From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where-is-my-sddm theme doesn't display background image
Date: Thu, 15 Feb 2024 15:05:54 +0000
Message-ID: <289060.c1946281391@nixpkgs.nixlore.dev>
In-Reply-To: <289060@nixpkgs.nixlore.dev>
References: <289060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289060#issuecomment-1946281391
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After some research in the original repo I've found [an issue](https://github.com/stepanzubkov/where-is-my-sddm-theme/issues/15) where the background image seems to not be able to be loaded unless is in the same directory as `theme.conf`.

This is not true. My current background image is in the nix store and everything works fine.

```fish
name_snrl in ~ 
> cat /run/current-system/sw/share/sddm/themes/where_is_my_sddm_theme/theme.conf.user 
[General]
background=/nix/store/b9pm2bvv10h6jnq3zdhb80wgwm5i0xjp-nixos-icons-2021-02-24/share/icons/hicolor/scalable/apps/nix-snowflake.svg
backgroundFill=#2e3440
backgroundMode=none
```
