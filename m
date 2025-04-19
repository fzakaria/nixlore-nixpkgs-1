From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgmstream: disable CELT support on non-x86_64
Date: Sat, 19 Apr 2025 07:30:16 +0000
Message-ID: <399984.c2816588965@nixpkgs.nixlore.dev>
In-Reply-To: <399984@nixpkgs.nixlore.dev>
References: <399984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399984#issuecomment-2816588965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399984`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gjay

  :white_check_mark: 4 packages built:

- audacious
- audacious-plugins
- vgmstream
- vgmstream.audacious

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gjay

  :white_check_mark: 4 packages built:

- audacious
- audacious-plugins
- vgmstream
- vgmstream.audacious

gjay was already broken for francis
