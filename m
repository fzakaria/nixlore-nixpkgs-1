From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: kill sound.enable and friends with fire
Date: Mon, 15 Jul 2024 07:34:14 +0000
Message-ID: <326262.rc1677416971@nixpkgs.nixlore.dev>
In-Reply-To: <326262.rc1677414068@nixpkgs.nixlore.dev>
References: <326262@nixpkgs.nixlore.dev> <326262.rc1677414068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326262#discussion_r1677416971
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
> @@ -3,132 +3,38 @@
>  
>  with lib;
>  
> -let
> -
> -  inherit (pkgs) alsa-utils;

Yes, sorry. Please test https://github.com/NixOS/nixpkgs/pull/327290
