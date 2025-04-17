From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: init at 3.0.0
Date: Thu, 17 Apr 2025 08:25:36 +0000
Message-ID: <397942.rc2048486102@nixpkgs.nixlore.dev>
In-Reply-To: <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
References: <397942@nixpkgs.nixlore.dev> <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397942#discussion_r2048486102
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    [Desktop Entry]
> +    Name=SkyEmu
> +    Comment=GameBoy, GameBoy Color, GameBoy Advance, and DS emulator
> +    Exec=$out/bin/SkyEmu
> +    Icon=skyemu
> +    Terminal=false
> +    Type=Application
> +    Categories=Game;Emulator;

https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-makeDesktopItem

```
desktopItems = [ (makeDesktopItem { ... }) ];

nativeBuildInputs = [ copyDesktopItems ];
```
