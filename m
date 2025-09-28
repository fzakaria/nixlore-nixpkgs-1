From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 28 Sep 2025 19:06:35 +0000
Message-ID: <326374.rc2386277386@nixpkgs.nixlore.dev>
In-Reply-To: <326374.rc2386002975@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.rc2386002975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r2386277386
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -28,29 +27,74 @@
> [...]
>      systemd
>      alsa-lib # needed for narrator
>      flite # needed for narrator
> -    libXxf86vm # needed only for versions <1.13
> -  ];
> -
> -  libPath = lib.makeLibraryPath ([
> +    xorg.libXxf86vm # needed only for versions <1.13

1.12.2 and older are still commonly used with mods
