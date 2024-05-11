From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: add enableSystemd option
Date: Sat, 11 May 2024 13:35:59 +0000
Message-ID: <310830.rc1597450060@nixpkgs.nixlore.dev>
In-Reply-To: <310830.patch.7c6e085d0dec@nixpkgs.nixlore.dev>
References: <310830@nixpkgs.nixlore.dev> <310830.patch.7c6e085d0dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310830#discussion_r1597450060
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -95,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]))
>    ] ++ lib.optionals enableGeoLocation [
>      geoclue2
> +  ] ++ lib.optionals enableSystemd [
> +    systemdMinimal # libsystemd

`lib.optional` for single optional item?
