From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Gnome extensions tophat pathfixes
Date: Mon, 13 Nov 2023 07:37:32 +0000
Message-ID: <267160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267160
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The tophat gnome extension needs a few more search path patches for gtop to get settings to work.

## Things done

- Built on platform(s)
  - [*] x86_64-linux

- [*] Tested basic functionality of all binary files (usually in `./result/bin/`)

Add path fixes to prefs.js and lib/shared.js

Options are now available again in the extension.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267160
base-commit: f361ec7705bde4c16f7c551d76032a89866e3daa
