From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-automation: fix lovelace card entrypoint
Date: Wed, 06 Dec 2023 10:15:03 +0000
Message-ID: <272403.rc1417051634@nixpkgs.nixlore.dev>
In-Reply-To: <272403.rc1416612286@nixpkgs.nixlore.dev>
References: <272403@nixpkgs.nixlore.dev> <272403.rc1416612286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272403#discussion_r1417051634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
> @@ -27,7 +27,7 @@ buildNpmPackage rec {
>      runHook postInstall
>    '';
>  
> -  passthru.entrypoint = "light-entity-card";
> +  passthru.entrypoint = "light-entity-card.js";

I actually first set string with the suffix ``.js`` and it took me probably 30 minutes to find this error.
