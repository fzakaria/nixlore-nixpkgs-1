From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: add wrapGAppsHook3
Date: Fri, 13 Jun 2025 20:05:56 +0000
Message-ID: <415737.rc2146009239@nixpkgs.nixlore.dev>
In-Reply-To: <415737.rc2144684739@nixpkgs.nixlore.dev>
References: <415737@nixpkgs.nixlore.dev> <415737.rc2144684739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415737#discussion_r2146009239
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>      qmake
>      qttools
>      wrapQtAppsHook
> +    wrapGAppsHook3

Thanks. Fixed as suggested
