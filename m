From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqglviewer: fix on darwin + add to qt6Packages
Date: Mon, 27 Jan 2025 11:53:09 +0000
Message-ID: <348549.c2615554476@nixpkgs.nixlore.dev>
In-Reply-To: <348549@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549#issuecomment-2615554476
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348549`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rtabmap

  :white_check_mark: 5 packages built:

- g2o
- g2o.debug
- g2o.dev
- kdePackages.libqglviewer (qt6Packages.libqglviewer)
- libsForQt5.libqglviewer

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- g2o
- g2o.dev

  :white_check_mark: 2 packages built:

- kdePackages.libqglviewer (qt6Packages.libqglviewer)
- libsForQt5.libqglviewer
