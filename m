From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] xdg-desktop-portal-hyprland: add security patch
Date: Tue, 23 Jul 2024 19:03:30 +0000
Message-ID: <329472.rc1688564090@nixpkgs.nixlore.dev>
In-Reply-To: <329472.patch.300e06cf5691@nixpkgs.nixlore.dev>
References: <329472@nixpkgs.nixlore.dev> <329472.patch.300e06cf5691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329472#discussion_r1688564090
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/default.nix
> @@ -33,6 +34,13 @@ stdenv.mkDerivation (self: {
>      hash = "sha256-wP611tGIWBA4IXShWbah7TxqdbvhfcfT2vnXalX/qzk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Add comment for patch?
