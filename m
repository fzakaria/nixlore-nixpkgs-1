From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencc: use system rapidjson to fix gcc 14 error
Date: Mon, 23 Sep 2024 18:28:12 +0000
Message-ID: <344004.c2369055227@nixpkgs.nixlore.dev>
In-Reply-To: <344004@nixpkgs.nixlore.dev>
References: <344004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344004#issuecomment-2369055227
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 344004` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- goldendict-ng
- kdePackages.fcitx5-chinese-addons
- libsForQt5.fcitx5-chinese-addons

  8 packages built:

- brise
- emacsPackages.rime
- fcitx5-rime
- ibus-engines.libpinyin
- ibus-engines.rime
- librime
- opencc
- rime-data
