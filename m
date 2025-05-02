From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: unbreak on clang
Date: Fri, 02 May 2025 14:10:48 +0000
Message-ID: <403630.c2847304399@nixpkgs.nixlore.dev>
In-Reply-To: <403630@nixpkgs.nixlore.dev>
References: <403630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403630#issuecomment-2847304399
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403630 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "olm-3.2.16" ]; }'`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- go-neb
- libkazv
- mtxclient
- weechatScripts.weechat-matrix-bridge

  :x: 7 packages failed to build:

- libcmatrix
- libsForQt5.libquotient (plasma5Packages.libquotient)
- libsForQt5.libquotient.dev (plasma5Packages.libquotient.dev)
- opsdroid
- opsdroid.dist
- quaternion (quaternion-qt6)
- quaternion-qt5

  :white_check_mark: 24 packages built:

- gomuks
- gomuks-web
- kdePackages.libquotient (qt6Packages.libquotient)
- kdePackages.libquotient.dev (qt6Packages.libquotient.dev)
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

- [quaternion](https://github.com/NixOS/nixpkgs/blob/13db18e751a58d41c0af06d698c45e647453f148/pkgs/applications/networking/instant-messengers/quaternion/default.nix#L22) has been broken for a while on both [x86_64-linux](https://hydra.nixos.org/build/295116911), [aarch64-linux](https://hydra.nixos.org/build/295116910)
- [quaternion-qt5](https://github.com/NixOS/nixpkgs/blob/13db18e751a58d41c0af06d698c45e647453f148/pkgs/applications/networking/instant-messengers/quaternion/default.nix#L22) has been broken for a while on both [x86_64-linux](https://hydra.nixos.org/build/294910676), [aarch64-linux](https://hydra.nixos.org/build/294910675)
- [opsdroid](https://github.com/NixOS/nixpkgs/blob/d66115b18ccf2fbb03da4f2ea8a41499eb8d3136/pkgs/by-name/op/opsdroid/package.nix#L8) has been broken for a while on both [x86_64-linux](https://hydra.nixos.org/build/295379419), [aarch64-linux](https://hydra.nixos.org/build/295379413)
- [plasma5Packages.libquotient](https://github.com/NixOS/nixpkgs/blob/d66115b18ccf2fbb03da4f2ea8a41499eb8d3136/pkgs/development/libraries/libquotient/default.nix#L17) has been broken for a while on both [x86_64-linux](https://hydra.nixos.org/build/294832996), [aarch64-linux](https://hydra.nixos.org/build/294832997)
- libcmatrix: fixed
