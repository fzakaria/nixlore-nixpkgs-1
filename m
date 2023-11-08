From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-probability: 0.19.0 -> 0.21.0
Date: Wed, 08 Nov 2023 09:17:24 +0000
Message-ID: <266225.rc1386252222@nixpkgs.nixlore.dev>
In-Reply-To: <266225.rc1386227520@nixpkgs.nixlore.dev>
References: <266225@nixpkgs.nixlore.dev> <266225.rc1386227520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266225#discussion_r1386252222
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -55,7 +55,7 @@ let
>  
>      fetchAttrs = {
>        # FIXME: tensorflow is currently marked as broken, update the hash once it's fixed
> -      sha256 = "sha256-0ChXujA2XpnkybrraN3FIJA/QkxLCfX97id2jMFzFJk=";
> +      sha256 = "sha256-1iO/eXz1wvSIRTmGuGZDF9VeDVTiWYnjw0Cby4n/6HM=";

Actually, this has to be `sha256`. It fails if I replace it with `hash`.
