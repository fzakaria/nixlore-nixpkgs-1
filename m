From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Mon, 20 May 2024 20:55:26 +0000
Message-ID: <307984.rc1607275789@nixpkgs.nixlore.dev>
In-Reply-To: <307984.rc1607222303@nixpkgs.nixlore.dev>
References: <307984@nixpkgs.nixlore.dev> <307984.rc1607222303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307984#discussion_r1607275789
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
> @@ -1,138 +1,164 @@
> [...]
> -    udev
>      libevdev
> -    alsa-lib
> +    libGL
> +    libXext
> +    libXrandr
> +    # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
> +    #mgba # Derivation doesn't support Darwin

[Oh, no...](https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1595249685)
