From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: fix and enable strictDeps
Date: Fri, 17 Jan 2025 20:27:05 +0000
Message-ID: <361689.c2599136887@nixpkgs.nixlore.dev>
In-Reply-To: <361689@nixpkgs.nixlore.dev>
References: <361689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361689#issuecomment-2599136887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361689`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- libsForQt5.fcitx5-chinese-addons (plasma5Packages.fcitx5-chinese-addons)

  :white_check_mark: 30 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-gtk.dev
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-openbangla-keyboard
- fcitx5-rime
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- libime
- libsForQt5.fcitx5-configtool (plasma5Packages.fcitx5-configtool)
- libsForQt5.fcitx5-qt (plasma5Packages.fcitx5-qt)
- libsForQt5.fcitx5-skk-qt (plasma5Packages.fcitx5-skk-qt)
- libsForQt5.fcitx5-unikey (plasma5Packages.fcitx5-unikey)
- libsForQt5.fcitx5-with-addons (plasma5Packages.fcitx5-with-addons)
- mlterm
- mlterm-wayland
