From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwaylandvideobridge: init at 0.2
Date: Mon, 16 Oct 2023 01:20:28 +0000
Message-ID: <261302.rc1360005220@nixpkgs.nixlore.dev>
In-Reply-To: <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
References: <261302@nixpkgs.nixlore.dev> <261302.patch.8bd1f2dbb3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261302#discussion_r1360005220
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/xwaylandvideobridge/default.nix b/pkgs/tools/wayland/xwaylandvideobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qt5.qtbase
> +    qt5.qtquickcontrols2
> +    qt5.qtx11extras
> +    libsForQt5.kdelibs4support
> +    libsForQt5.kpipewire

```suggestion
    qtbase
    qtquickcontrols2
    qtx11extras
    kdelibs4support
    kpipewire
```
