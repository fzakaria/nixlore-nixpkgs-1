From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: remove deprecated functions and attributes
Date: Wed, 26 Jun 2024 23:58:22 +0000
Message-ID: <322755.rc1655658158@nixpkgs.nixlore.dev>
In-Reply-To: <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
References: <322755@nixpkgs.nixlore.dev> <322755.patch.a426ee8396fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322755#discussion_r1655658158
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1372,30 +1350,14 @@ let
> [...]
> -    (k: lib.warn "External use of `lib.modules.${k}` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/.")
> -    {
> -      inherit
> -        applyModuleArgsIfFunction
> -        dischargeProperties
> -        mergeModules
> -        mergeModules'
> -        pushDownProperties

I'm not sure about this one, check https://github.com/NixOS/nixpkgs/issues/238592. And ping @roberth about these
