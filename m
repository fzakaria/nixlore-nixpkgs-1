From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 2.13.0 -> 2.13.1
Date: Thu, 08 May 2025 12:50:11 +0000
Message-ID: <404365.r2825024409@nixpkgs.nixlore.dev>
In-Reply-To: <404365@nixpkgs.nixlore.dev>
References: <404365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404365#pullrequestreview-2825024409
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404365`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- animeko
- gjay
- qmmp
- qmplay2 (qmplay2-qt6)

  :white_check_mark: 6 packages built:

- audacious
- audacious-plugins
- libsidplayfp
- libsidplayfp.doc
- qmplay2-qt5
- sidplayfp

---

- animeko: [animeko-x86_64-linux.log](https://github.com/user-attachments/files/20102993/animeko-x86_64-linux.log)
  Unrelated, something in a Gradle talk for generating BBCode grammar.
- gjay: [gjay-x86_64-linux.log](https://github.com/user-attachments/files/20103005/gjay-x86_64-linux.log)
  Unrelated, compiler seems unhappy with some implicit function declarations instead of properly including headers. Looks like [upstream commit `9f6d5f1dafaa117eba8100a204856e358f1afcd0`](https://sourceforge.net/p/gjay/code/ci/9f6d5f1dafaa117eba8100a204856e358f1afcd0/?page=1#diff-13) would fix this, but untested.
- qmmp and qmplay2-qt6 failures seem unchanged from last time: https://github.com/NixOS/nixpkgs/pull/398680#pullrequestreview-2779938099

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
