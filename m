From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: fix cross compilation
Date: Sun, 22 Dec 2024 09:44:54 +0000
Message-ID: <367009.r2519587294@nixpkgs.nixlore.dev>
In-Reply-To: <367009@nixpkgs.nixlore.dev>
References: <367009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367009#pullrequestreview-2519587294
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367009`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- libsForQt5.discover (plasma5Packages.discover)

  :white_check_mark: 26 packages built:

- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators

`libsForQt5.discover` is already broken https://hydra.nixos.org/build/281464945

Fixes `pkgsCross.aarch64-multiplatform.fwupd`

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
