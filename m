From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 09:23:22 +0000
Message-ID: <307726.rc1584436982@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1584383572@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1584383572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584436982
X-GitHub-Login: yavko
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

Idk how I didn't spot this...
