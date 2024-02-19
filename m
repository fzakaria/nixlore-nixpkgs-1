From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Mon, 19 Feb 2024 07:57:12 +0000
Message-ID: <289748.rc1494137555@nixpkgs.nixlore.dev>
In-Reply-To: <289748.rc1493767950@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.rc1493767950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1494137555
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -110,13 +112,6 @@ stdenv.mkDerivation rec {
>      unset XDG_DATA_DIRS
>    '';
>  
> -  postFixup = ''
> -    # Avoid double wrapping
> -    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")

:+1: We don't need them.
