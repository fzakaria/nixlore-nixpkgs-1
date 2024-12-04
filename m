From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.16.0 -> 0.16.1
Date: Wed, 04 Dec 2024 08:08:00 +0000
Message-ID: <361476.rc1868917963@nixpkgs.nixlore.dev>
In-Reply-To: <361476.patch.4c0bd04c5dff@nixpkgs.nixlore.dev>
References: <361476@nixpkgs.nixlore.dev> <361476.patch.4c0bd04c5dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361476#discussion_r1868917963
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -52,6 +53,7 @@ rustPlatform.buildRustPackage rec {
>        hicolor-icon-theme
>        gsettings-desktop-schemas
>        libxkbcommon
> +      libdbusmenu-gtk3

This is optional to the `tray` feature
