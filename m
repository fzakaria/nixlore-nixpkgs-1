From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Mon, 27 Jan 2025 22:13:59 +0000
Message-ID: <373921.rc1931255393@nixpkgs.nixlore.dev>
In-Reply-To: <373921.patch.2a1761b2c336@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.patch.2a1761b2c336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1931255393
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    libqt5pas
> +    libX11
> +    ffmpeg
> +    qtbase

```suggestion
    qtbase
    numactl
```
Had to add this to find `libnuma.so.1`
