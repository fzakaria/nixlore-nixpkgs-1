From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide/nixos: remove `with lib;` part 5
Date: Thu, 05 Dec 2024 14:03:08 +0000
Message-ID: <335647.rc1871442495@nixpkgs.nixlore.dev>
In-Reply-To: <335647.patch.e693f4b95392@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev> <335647.patch.e693f4b95392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647#discussion_r1871442495
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -80,95 +76,84 @@ in
> [...]
>          default = "https://location.services.mozilla.com/v1/geolocate?key=geoclue";
>          example = "https://www.googleapis.com/geolocation/v1/geolocate?key=YOUR_KEY";
>          description = ''
>            The url to the wifi GeoLocation Service.
>          '';
>        };
>  
> -      package = mkOption {

bad merge
