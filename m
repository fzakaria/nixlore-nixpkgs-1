From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pyside6: allow optional dependencies for darwin
Date: Mon, 22 Jul 2024 21:45:42 +0000
Message-ID: <329238.c2243868274@nixpkgs.nixlore.dev>
In-Reply-To: <329238@nixpkgs.nixlore.dev>
References: <329238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329238#issuecomment-2243868274
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 329238` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- comic-mandown: plain log <https://termbin.com/k9xq>

  1 package failed to build and are new build failure:

- comic-mandown.dist: plain log <https://termbin.com/nbov>

29 packages built:

- cutter
- cutterPlugins.rz-ghidra
- flashgbx
- flashgbx.dist
- kdePackages.falkon
- kdePackages.falkon.debug
- kdePackages.falkon.dev
- kdePackages.falkon.devtools
- nitrokey-app2
- nitrokey-app2.dist
- normcap
- normcap.dist
- onedrivegui
- onedrivegui.dist
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- openusd
- python311Packages.pyside6
- python312Packages.pyside6
- retool
- retool.dist
- smb3-foundry
- streamdeck-ui
- streamdeck-ui.dist
- syncplay
- typstwriter
- typstwriter.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cutter:

got build log for '/nix/store/7iawsv10d4mb4inzw8g4dk14nq0g9bhp-cutter-2.3.4' from 'daemon'
When evaluating attribute ‘cutter’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/rizin/cutter.nix:88:5:
```
   |
88 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

cutterPlugins.rz-ghidra:

got build log for '/nix/store/4g65cg485d8wsgr1gxqnnsr55cjbblx9-rz-ghidra-0.7.0' from 'daemon'
When evaluating attribute ‘cutterPlugins.rz-ghidra’:
warning: unclear-gpl
`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/rizin/rz-ghidra.nix:56:5:
```
   |
56 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
