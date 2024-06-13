From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron: 28.3.1 -> 28.3.3, 29.4.0 -> 29.4.2, 30.0.6 -> 30.1.1
Date: Thu, 13 Jun 2024 20:33:59 +0000
Message-ID: <317044.c2166715735@nixpkgs.nixlore.dev>
In-Reply-To: <317044@nixpkgs.nixlore.dev>
References: <317044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317044#issuecomment-2166715735
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 317044` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- blockbench
- deltachat-desktop
- electron_28
- electron_28-bin
- itch
- lx-music-desktop
- mattermost-desktop

  62 packages built:

- affine
- antares
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- breitbandmessung
- bruno
- camunda-modeler
- drawio
- drawio-headless
- electron (electron_30)
- electron-bin (electron_30-bin)
- electron_29
- electron_29-bin
- element-desktop
- element-desktop-wayland
- fcast-receiver
- feishin
- freetube
- headset
- heroic
- heroic-unwrapped
- jitsi-meet-electron
- koodo-reader
- kuro
- morgen
- nix-tour
- obsidian
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- passky-desktop
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- r2modman
- redisinsight
- revolt-desktop
- sharedown
- siyuan
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- tetrio-desktop
- thedesk
- threema-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- vesktop
- vieb
- webcord
- webcord-vencord
- youtube-music
- ytdownloader

~~~
# git describe --abbrev=40
24.05-pre-87571-ga3ba07a2b6fb2d5374ccad78228b136ca8bd37da
~~~

`element-desktop` runs fine under wayland/sway.
