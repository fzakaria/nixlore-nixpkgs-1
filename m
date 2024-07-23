From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pyside6: allow optional dependencies for darwin
Date: Tue, 23 Jul 2024 07:31:55 +0000
Message-ID: <329238.c2244467173@nixpkgs.nixlore.dev>
In-Reply-To: <329238@nixpkgs.nixlore.dev>
References: <329238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329238#issuecomment-2244467173
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329238` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- cutter
- cutterPlugins.rz-ghidra
- normcap
- normcap.dist
- onionshare-gui
- onionshare-gui.dist
- streamdeck-ui
- streamdeck-ui.dist

  3 packages failed to build:

- comic-mandown
- comic-mandown.dist
- openusd

  14 packages built:

- flashgbx
- flashgbx.dist
- nitrokey-app2
- nitrokey-app2.dist
- onionshare
- onionshare.dist
- python311Packages.pyside6
- python312Packages.pyside6
- retool
- retool.dist
- smb3-foundry
- syncplay
- typstwriter
- typstwriter.dist
