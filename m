From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Mon, 02 Jun 2025 23:13:45 +0000
Message-ID: <405944.c2932829280@nixpkgs.nixlore.dev>
In-Reply-To: <405944@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#issuecomment-2932829280
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, these two forks still require the qt 6.9 patch.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405944`
Commit: `78315dfc5437381bc1d492814eee622fcd50455d`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- ayugram-desktop
- materialgram

  :white_check_mark: 15 packages built:

- _64gram
- haskellPackages.tdlib
- haskellPackages.tdlib.doc
- kotatogram-desktop
- lomiri.teleports
- paper-plane
- python312Packages.python-telegram
- python312Packages.python-telegram.dist
- python313Packages.python-telegram
- python313Packages.python-telegram.dist
- tdlib
- telegram-desktop
- tests.pkg-config.defaultPkgConfigPackages.tdjson
- tg
- tg.dist
