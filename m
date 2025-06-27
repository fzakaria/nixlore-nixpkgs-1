From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: improve quality of the desktop entry
Date: Fri, 27 Jun 2025 15:09:49 +0000
Message-ID: <419474.rc2172254872@nixpkgs.nixlore.dev>
In-Reply-To: <419474.rc2165075316@nixpkgs.nixlore.dev>
References: <419474@nixpkgs.nixlore.dev> <419474.rc2165075316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419474#discussion_r2172254872
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
> @@ -125,24 +125,23 @@ buildNpmPackage {
> [...]
>    desktopItems = [
>      (makeDesktopItem {
> -      exec = "tidal-hifi";
> -      name = "TIDAL Hi-Fi";
> -      desktopName = "tidal-hifi";
> -      genericName = "TIDAL Hi-Fi";
> -      comment = "The web version of listen.tidal.com running in electron with hifi support thanks to widevine.";
> +      name = self.pname;

> `name` (String)
>
> The name of the desktop file in the Nix store.

Seems like a match.
It is not the `Name` field of the desktop entry, so it seems quite inconsequential.
LGTM.
