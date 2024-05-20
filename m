From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Mon, 20 May 2024 20:54:03 +0000
Message-ID: <307984.rc1607273874@nixpkgs.nixlore.dev>
In-Reply-To: <307984.rc1607221172@nixpkgs.nixlore.dev>
References: <307984@nixpkgs.nixlore.dev> <307984.rc1607221172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307984#discussion_r1607273874
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
> @@ -1,138 +1,164 @@
> [...]
> -    xz
> +    miniupnpc
> +    #minizip-ng # Not wanting to make a mess with patches, leaving the vendored one for now
> +    openal
> +    pugixml
>      qtbase
> +    qtsvg
> +    #SDL2 # Not used yet

I'm assuming that, on PrimeHack's next version (which will be rebased on current Dolphin), someone (e.g., me) may forget to update the build inputs.
