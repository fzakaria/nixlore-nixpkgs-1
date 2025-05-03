From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: unbreak on clang
Date: Sat, 03 May 2025 12:18:29 +0000
Message-ID: <403630.c2848599589@nixpkgs.nixlore.dev>
In-Reply-To: <403630@nixpkgs.nixlore.dev>
References: <403630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403630#issuecomment-2848599589
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403630 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "olm-3.2.16" ]; }'`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chatty
- libcmatrix

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chatty
- libcmatrix

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- go-neb
- libkazv
- mtxclient
- weechatScripts.weechat-matrix-bridge

  :x: 6 packages failed to build:

- libsForQt5.libquotient (plasma5Packages.libquotient)
- libsForQt5.libquotient.dev (plasma5Packages.libquotient.dev)
- opsdroid
- opsdroid.dist
- quaternion (quaternion-qt6)
- quaternion-qt5

  :white_check_mark: 25 packages built:

- gomuks
- gomuks-web
- kdePackages.libquotient (qt6Packages.libquotient)
- kdePackages.libquotient.dev (qt6Packages.libquotient.dev)
- libcmatrix
- matrix-commander
- matrix-commander.dist
- maubot (python312Packages.maubot)
- maubot.dist (python312Packages.maubot.dist)
- mautrix-discord
- mautrix-gmessages
- mautrix-meta
- mautrix-signal
- mautrix-slack
- mautrix-whatsapp
- meowlnir
- olm
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- pidginPackages.purple-matrix
- python312Packages.python-olm
- python312Packages.python-olm.dist
- weechatScripts.weechat-matrix

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- go-neb
- libkazv
- mtxclient
- weechatScripts.weechat-matrix-bridge

  :x: 6 packages failed to build:

- libsForQt5.libquotient (plasma5Packages.libquotient)
- libsForQt5.libquotient.dev (plasma5Packages.libquotient.dev)
- opsdroid
- opsdroid.dist
- quaternion (quaternion-qt6)
- quaternion-qt5

  :white_check_mark: 25 packages built:

- gomuks
- gomuks-web
- kdePackages.libquotient (qt6Packages.libquotient)
- kdePackages.libquotient.dev (qt6Packages.libquotient.dev)
- libcmatrix
- matrix-commander
- matrix-commander.dist
- maubot (python312Packages.maubot)
- maubot.dist (python312Packages.maubot.dist)
- mautrix-discord
- mautrix-gmessages
- mautrix-meta
- mautrix-signal
- mautrix-slack
- mautrix-whatsapp
- meowlnir
- olm
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- pidginPackages.purple-matrix
- python312Packages.python-olm
- python312Packages.python-olm.dist
- weechatScripts.weechat-matrix
