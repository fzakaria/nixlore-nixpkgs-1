From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] session-desktop 1.11.4 -> 1.11.5
Date: Fri, 05 Jan 2024 10:38:35 +0000
Message-ID: <278901.rc1442723797@nixpkgs.nixlore.dev>
In-Reply-To: <278901.patch.04953434ac9b@nixpkgs.nixlore.dev>
References: <278901@nixpkgs.nixlore.dev> <278901.patch.04953434ac9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278901#discussion_r1442723797
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -12,7 +12,7 @@ in appimageTools.wrapAppImage rec {
>      src = fetchurl {
>        url = "https://github.com/lbryio/lbry-desktop/releases/download/v${version}/LBRY_${version}.AppImage";
>        # Gotten from latest-linux.yml
> -      hash = "sha512-WZB2pMzSuWGPj6uad+rIECOhuWEOxi0hVUQifOrhUrKj4SnBDws+oy7V2+NpDGkzbG+Kf3IO8rcWBD4wfFoo2Q==";

doesn't seem related, so updating this should be a separate PR
