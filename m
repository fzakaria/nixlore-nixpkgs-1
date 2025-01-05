From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: fix aarch64 build
Date: Sun, 05 Jan 2025 10:47:20 +0000
Message-ID: <370181.c2571582441@nixpkgs.nixlore.dev>
In-Reply-To: <370181@nixpkgs.nixlore.dev>
References: <370181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370181#issuecomment-2571582441
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370181`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- hw-probe
- nixos-facter

  :white_check_mark: 5 packages built:

- hwinfo
- hwinfo.bin
- hwinfo.dev
- hwinfo.lib
- libx86emu
