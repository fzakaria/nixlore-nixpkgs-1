From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Electron updates
Date: Thu, 08 Feb 2024 11:27:24 +0000
Message-ID: <287045.c1933878791@nixpkgs.nixlore.dev>
In-Reply-To: <287045@nixpkgs.nixlore.dev>
References: <287045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287045#issuecomment-1933878791
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not test the outputs, but I did throw some compute at it, if that's of any help.
I can also provide the build outputs or if you tell me what to test I can try to do that as well :)

Result of `nixpkgs-review pr 287045` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- redisinsight
- sharedown

  53 packages built:

- authy
- bilibili
- bitwarden
- bruno
- camunda-modeler
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_28)
- electron_26
- electron_27
- element-desktop
- element-desktop-wayland
- freetube
- headset
- heroic
- heroic-unwrapped
- itch
- jitsi-meet-electron
- logseq
- mattermost-desktop
- micropad
- morgen
- nix-tour
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- pocket-casts
- podman-desktop
- pritunl-client
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- r2modman
- revolt-desktop
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- thedesk
- threema-desktop
- tutanota-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- vesktop
- vieb
- webcord
- webcord-vencord
- webtorrent_desktop
- youtube-music

~~~bash
# git describe --abbrev=40
24.05-pre-30125-g4fd34a1ef73f770af436e338752a689114b62d09
~~~
