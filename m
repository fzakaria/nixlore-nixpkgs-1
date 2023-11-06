From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.1.1 -> 5.1.5
Date: Mon, 06 Nov 2023 01:02:22 +0000
Message-ID: <265589.r1714121159@nixpkgs.nixlore.dev>
In-Reply-To: <265589@nixpkgs.nixlore.dev>
References: <265589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265589#pullrequestreview-1714121159
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 265589` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-chewing
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-openbangla-keyboard
- fcitx5-rime
- fcitx5-skk
- fcitx5-skk-qt
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-unikey
- fcitx5-with-addons
- libime
- libsForQt5.fcitx5-qt (plasma5Packages.fcitx5-qt)
- mlterm
- mlterm-wayland

Tested `chineseaddon` as well as setting `GTK_IM_MODULE=wayland`.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
