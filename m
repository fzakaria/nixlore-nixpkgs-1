From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gengetopt: fix build with clang 16
Date: Thu, 09 Nov 2023 01:08:06 +0000
Message-ID: <266222.c1803005129@nixpkgs.nixlore.dev>
In-Reply-To: <266222@nixpkgs.nixlore.dev>
References: <266222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266222#issuecomment-1803005129
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266222` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- gnucash
- latte-dock
- libsForQt5.bismuth
- libsForQt5.krohnkite
- libsForQt5.kwin-dynamic-workspaces
- libsForQt5.kwin-tiling
- libsForQt5.kzones
- libsForQt5.parachute
- lightly-boehs
- lightly-qt
- mojave-gtk-theme
- nordic
- nordic.sddm
- plasma5Packages.bismuth
- plasma5Packages.krohnkite
- plasma5Packages.kwin-dynamic-workspaces
- plasma5Packages.kwin-tiling
- plasma5Packages.kzones
- plasma5Packages.parachute
- shairport-sync
- step-kms-plugin
- vimix-gtk-themes
- whitesur-gtk-theme
- zmap
- zmap.man

  8 packages built:

- gengetopt
- homebank
- lcalc
- libofx
- mmv
- roc-toolkit
- roc-toolkit.dev
- yubico-piv-tool
