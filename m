From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] davinci-resolve: fix desktop item, fix mainProgram for studio variant
Date: Sun, 07 Jan 2024 00:36:46 +0000
Message-ID: <278164.c1879895140@nixpkgs.nixlore.dev>
In-Reply-To: <278164@nixpkgs.nixlore.dev>
References: <278164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278164#issuecomment-1879895140
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately no icon file, perhaps it’s somewhere, but I just looked for “icon” files in the drv output and came up with only seemingly-irrelevant results.
```
$ find /nix/store/*-davinci-resolve-studio-18.6.4/ -iname '*.desktop' -exec cat '{}' \; | grep -i icon | sort -u
Icon=applications-system
Icon=blackmagicraw-player
Icon=blackmagicraw-speedtest
Icon=RESOLVE_INSTALL_LOCATION/graphics/DV_Panels.png
Icon=RESOLVE_INSTALL_LOCATION/graphics/DV_Resolve.png
Icon=RESOLVE_INSTALL_LOCATION/graphics/DV_Uninstall.png
Icon=RESOLVE_INSTALL_LOCATION/graphics/Remote_Monitoring.png
$ find /nix/store/*-davinci-resolve-studio-18.6.4/ -iwholename '*/graphics/*.png' -exec basename '{}' \; | sort -u
application-x-braw-clip_256x256_mimetypes.png
application-x-braw-clip_48x48_mimetypes.png
application-x-braw-sidecar_256x256_mimetypes.png
application-x-braw-sidecar_48x48_mimetypes.png
blackmagicraw-player_256x256_apps.png
blackmagicraw-player_48x48_apps.png
blackmagicraw-speedtest_256x256_apps.png
blackmagicraw-speedtest_48x48_apps.png
DV_Panels.png
DV_ResolveBin.png
DV_Resolve.png
DV_ResolveProj.png
DV_ResolveTimeline.png
DV_ServerAccess.png
DV_Server.png
DV_TemplateBundle.png
DV_Uninstall.png
Remote_Monitoring.png
watermark.png
```
