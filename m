From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Mon, 20 May 2024 20:54:00 +0000
Message-ID: <307984.rc1607273804@nixpkgs.nixlore.dev>
In-Reply-To: <307984.rc1607220811@nixpkgs.nixlore.dev>
References: <307984@nixpkgs.nixlore.dev> <307984.rc1607220811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307984#discussion_r1607273804
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
> @@ -1,138 +1,164 @@
> [...]
> +    lzo
>      mbedtls_2
> -    soundtouch
> -    sfml
> -    fmt
> -    xz
> +    miniupnpc
> +    #minizip-ng # Not wanting to make a mess with patches, leaving the vendored one for now

It's because I'm updating `./find-minizip-ng.patch` on #307975, and I don't want to have two different patches.
(Also, there's no regression: it was vendored before, and the comment will remind me to properly add it when upstream fixes stuff, so that I only have to patch only upstream Dolphin, or neither of them)
