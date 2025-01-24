From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goattracker: 2.76 -> 2.77
Date: Fri, 24 Jan 2025 11:23:33 +0000
Message-ID: <375816.rc1928533640@nixpkgs.nixlore.dev>
In-Reply-To: <375816.rc1927756308@nixpkgs.nixlore.dev>
References: <375816@nixpkgs.nixlore.dev> <375816.rc1927756308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375816#discussion_r1928533640
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/goattracker/default.nix b/pkgs/applications/audio/goattracker/default.nix
> @@ -35,15 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "2.76"; # normal
> +      "2.77"; # normal
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/goattracker2/GoatTracker_${finalAttrs.version}${lib.optionalString isStereo "_Stereo"}.zip";
>      sha256 =
>        if isStereo then
>          "1hiig2d152sv9kazwz33i56x1c54h5sh21ipkqnp6qlnwj8x1ksy" # stereo

Nevermind! While usually they get updated in lockstep, this time we only have a regular goattracker update.
