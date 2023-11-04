From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] station: 1.52.2 -> 2.5.0
Date: Sat, 04 Nov 2023 03:08:54 +0000
Message-ID: <265341.rc1382324458@nixpkgs.nixlore.dev>
In-Reply-To: <265341.patch.b0f259639ced@nixpkgs.nixlore.dev>
References: <265341@nixpkgs.nixlore.dev> <265341.patch.b0f259639ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265341#discussion_r1382324458
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/station/default.nix b/pkgs/applications/networking/station/default.nix
> @@ -1,13 +1,13 @@
>  { appimageTools, fetchurl, lib }:
> -
>  let
>    pname = "station";
> -  version = "1.52.2";
> +  version = "v2.5.0";
> +  arch = "x86_64";

I don't think this variable is useful because it is a string literal.
