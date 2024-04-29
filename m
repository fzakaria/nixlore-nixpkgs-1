From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Mon, 29 Apr 2024 21:52:32 +0000
Message-ID: <307726.rc1583824871@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1583236280@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1583236280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1583824871
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -44,6 +47,9 @@ rustPlatform.buildRustPackage rec {
>      gsettings-desktop-schemas
>      libxkbcommon
>      openssl
> +    luajit
> +    lua51Packages.lgi
> +    libpulseaudio

I don't think this package even feature checks
