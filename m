From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Cinnamon 6.4
Date: Sun, 01 Dec 2024 03:12:18 +0000
Message-ID: <359855.r2471300456@nixpkgs.nixlore.dev>
In-Reply-To: <359855@nixpkgs.nixlore.dev>
References: <359855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359855#pullrequestreview-2471300456
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'll test on an actual machine and comment again if I have the time, but everything builds and diff LGTM. Great work!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 359855`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 26 packages built:

- arc-theme
- cinnamon-common
- cinnamon-control-center
- cinnamon-desktop
- cinnamon-desktop.dev
- cinnamon-gsettings-overrides
- cinnamon-menus
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- cinnamon-settings-daemon.dev
- cinnamon-translations
- cjs
- cjs.dev
- muffin
- muffin.dev
- muffin.man
- nemo
- nemo-emblems
- nemo-emblems.dist
- nemo-fileroller
- nemo-python
- nemo-with-extensions
- nemo.dev
- xdg-desktop-portal-xapp
- xviewer

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
