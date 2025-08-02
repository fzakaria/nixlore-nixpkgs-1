From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt: 3.1.2 -> 3.1.3
Date: Sat, 02 Aug 2025 12:21:14 +0000
Message-ID: <424063.r3081019446@nixpkgs.nixlore.dev>
In-Reply-To: <424063@nixpkgs.nixlore.dev>
References: <424063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424063#pullrequestreview-3081019446
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

snapcraft already [fails on Hydra](https://hydra.nixos.org/build/303765725), therefore seems unrelated to changes in apt.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424063`
Commit: `f6ffcf17ef90daae09109c9d4dbe9453f8f7085c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- snapcraft
- snapcraft.dist

  :white_check_mark: 59 packages built:

- apt
- apt.dev
- apt.doc
- apt.man
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- lomiri.libusermetrics
- lomiri.libusermetrics.dev
- lomiri.libusermetrics.doc
- lomiri.lomiri
- lomiri.lomiri-app-launch
- lomiri.lomiri-app-launch.dev
- lomiri.lomiri-app-launch.doc
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.morph-browser
- lomiri.morph-browser.doc
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- protonvpn-gui
- protonvpn-gui.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- python312Packages.python-apt
- python312Packages.python-apt.dist
- python313Packages.proton-vpn-network-manager
- python313Packages.proton-vpn-network-manager.dist
- python313Packages.python-apt
- python313Packages.python-apt.dist
- ubports-click

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
