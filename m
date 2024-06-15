From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] electron: 28.3.1 -> 28.3.3, 29.4.0 -> 29.4.2, 30.0.6 -> 30.1.1
Date: Sat, 15 Jun 2024 21:18:44 +0000
Message-ID: <319752.c2170872373@nixpkgs.nixlore.dev>
In-Reply-To: <319752@nixpkgs.nixlore.dev>
References: <319752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319752#issuecomment-2170872373
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319752` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- itch

  58 packages built:

- affine
- antares
- bilibili
- bitwarden-directory-connector
- breitbandmessung
- bruno
- camunda-modeler
- drawio
- drawio-headless
- electron (electron_29)
- electron-bin (electron_29-bin)
- electron_28-bin
- electron_30
- electron_30-bin
- element-desktop
- element-desktop-wayland
- fcast-receiver
- freetube
- headset
- heroic
- heroic-unwrapped
- jitsi-meet-electron
- koodo-reader
- kuro
- nix-tour
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- passky-desktop
- podman-desktop
- pritunl-client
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

~~~shell
# git describe --abbrev=40
24.05-pre-80324-g96f1cba7c31e7555c6b848a1972f110ce8af07fe
~~~

`electron-desktop` runs fine for me under `nixos-unstable`.
