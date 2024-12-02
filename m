From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensordict: disable flaky test_map_iter_interrupt_early on all platforms
Date: Mon, 02 Dec 2024 09:18:10 +0000
Message-ID: <361008.c2510980220@nixpkgs.nixlore.dev>
In-Reply-To: <361008@nixpkgs.nixlore.dev>
References: <361008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361008#issuecomment-2510980220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361008`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python311Packages.tensordict
- python311Packages.tensordict.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python311Packages.tensordict
- python311Packages.tensordict.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 4 packages built:

- python311Packages.tensordict
- python311Packages.tensordict.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 4 packages built:

- python311Packages.tensordict
- python311Packages.tensordict.dist
- python312Packages.tensordict
- python312Packages.tensordict.dist
