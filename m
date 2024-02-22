From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.11] chromium: 121.0.6167.184 -> 122.0.6261.57, chromedriver: 121.0.6167.85 -> 122.0.6261.57
Date: Thu, 22 Feb 2024 15:53:28 +0000
Message-ID: <290453.r1896219288@nixpkgs.nixlore.dev>
In-Reply-To: <290453@nixpkgs.nixlore.dev>
References: <290453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290453#pullrequestreview-1896219288
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 290453` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  74 packages built:

- authy
- aws-azure-login
- bilibili
- bitwarden
- camunda-modeler
- chromedriver
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- electron
- electron_26
- electron_28
- element-desktop
- element-desktop-wayland
- fast-cli
- freetube
- geogebra6
- google-chrome
- headset
- heroic
- heroic-unwrapped
- itch
- jitsi-meet-electron
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- micropad
- netflix
- nix-tour
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- playwright-test
- pocket-casts
- podman-desktop
- pritunl-client
- puppeteer-cli
- python310Packages.mkdocs-drawio-exporter
- python310Packages.mkdocs-drawio-exporter.dist
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- redisinsight
- revolt-desktop
- selendroid
- selenium-server-standalone
- sharedown
- sitespeed-io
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
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop

---

~~~bash
# git describe --abbrev=40
23.11-3654-g700804df18b73e2fe360d950f371aaec1691dea2
# nix-build nixos/tests/chromium.nix -A stable
/nix/store/ra7f46af3wwmvy3cbjjbrdgjs7dp0ws7-vm-test-run-chromium-stable
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
