From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Sun, 26 Nov 2023 18:18:11 +0000
Message-ID: <270121.rc1405454894@nixpkgs.nixlore.dev>
In-Reply-To: <270121.rc1405427543@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev> <270121.rc1405427543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#discussion_r1405454894
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, appimageTools
> +, fetchurl
> +, pkgs
> +}:
> +
> +let
> +  name = "spacedrive";

The rule about the name variable can be found here:
[https://github.com/NixOS/nixpkgs/blob/5689f242a1532ee4281e64fa98170db18ce6d234/doc/build-helpers/images/appimagetools.section.md](https://github.com/NixOS/nixpkgs/blob/5689f242a1532ee4281e64fa98170db18ce6d234/doc/build-helpers/images/appimagetools.section.md)
