From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 11:31:12 +0000
Message-ID: <307726.rc1584631656@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1584383572@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1584383572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584631656
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -43,8 +49,10 @@ rustPlatform.buildRustPackage rec {
>      hicolor-icon-theme
>      gsettings-desktop-schemas
>      libxkbcommon
> -    openssl
> -  ];
> +    libpulseaudio

Thanks for the spot, fixed in https://github.com/NixOS/nixpkgs/pull/307726/commits/8d31eb6ea2828b5ca755869f995556c069af6ec4
