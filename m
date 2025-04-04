From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [broken] livekit-libwebrtc: m114 -> 125-unstable-2025-03-24
Date: Fri, 04 Apr 2025 14:06:05 +0000
Message-ID: <396016.rc2028879948@nixpkgs.nixlore.dev>
In-Reply-To: <396016@nixpkgs.nixlore.dev>
References: <396016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396016#discussion_r2028879948
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -74,7 +74,7 @@ let
>  in
>  stdenv.mkDerivation {
>    pname = "livekit-libwebrtc";
> -  version = "m114";

This is a mistake I made in the original PR (sorry!), but package versions must always start with a number (so no "m" prefix like upstream).

Upstream doesn't do tagged releases, but I think it'd still be more fitting to use "125-unstable-2025-03-24" here than the usual "0-unstable-2025-03-24", because the 125 denotes the API compatibility of the release and otherwise it'd be unclear from which branch this commit is coming.
