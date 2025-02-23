From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquid-dsp: don't leak impure builder cpu extensions into the build
Date: Sun, 23 Feb 2025 08:49:03 +0000
Message-ID: <384350.c2676713079@nixpkgs.nixlore.dev>
In-Reply-To: <384350@nixpkgs.nixlore.dev>
References: <384350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384350#issuecomment-2676713079
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-darwin` builds, but I didn't launch the binaries.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384350`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cubicsdr
- fm-tune
- inspectrum
- liquid-dsp

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- cubicsdr
- fm-tune
- liquid-dsp
