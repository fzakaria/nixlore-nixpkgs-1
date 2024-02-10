From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmpc: add missing desktop file
Date: Sat, 10 Feb 2024 10:07:12 +0000
Message-ID: <287596.rc1485042260@nixpkgs.nixlore.dev>
In-Reply-To: <287596.patch.4f9d00dc4c37@nixpkgs.nixlore.dev>
References: <287596@nixpkgs.nixlore.dev> <287596.patch.4f9d00dc4c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287596#discussion_r1485042260
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gmpc/default.nix b/pkgs/applications/audio/gmpc/default.nix
> @@ -56,6 +67,17 @@ stdenv.mkDerivation rec {
>      hicolor-icon-theme
>    ];
>  
> +  desktopItems = [
> +    (makeDesktopItem {

But sources contains data/gmpc.desktop.in, can we just install it?
