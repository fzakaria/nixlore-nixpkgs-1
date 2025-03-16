From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Sun, 16 Mar 2025 15:03:02 +0000
Message-ID: <371519.r2688720555@nixpkgs.nixlore.dev>
In-Reply-To: <371519@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#pullrequestreview-2688720555
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No regressions, lxpanel is broken on master

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371519`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lxpanel (lxde.lxpanel)

  :white_check_mark: 16 packages built:

- jgmenu
- libfm
- libfm-extra
- lxqt.libfm-qt
- lxqt.libfm-qt_1_4
- lxqt.lximage-qt
- lxqt.lxqt-archiver
- lxqt.lxqt-panel
- lxqt.lxqt-qtplugin
- lxqt.lxqt-qtplugin_1_4
- lxqt.lxqt-runner
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.xdg-desktop-portal-lxqt
- menu-cache
- openbox-menu
- pcmanfm

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
