From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: 1.0.0 -> 1.0.1
Date: Tue, 31 Dec 2024 22:46:36 +0000
Message-ID: <369782.c2566741923@nixpkgs.nixlore.dev>
In-Reply-To: <369782@nixpkgs.nixlore.dev>
References: <369782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369782#issuecomment-2566741923
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will merge in a couple hours if there are no other reviews
```console
$ nix-build nixpkgs -A ghostty.passthru.tests
[...]
/nix/store/lf2f983h0abw4kh5paadkyfk39m9ydm4-vm-test-run-all-terminfo
/nix/store/644h4iaiwl3khmlx2jdrp9qsrlvmrwly-vm-test-run-terminal-emulator-ghostty
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369782`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

---
### `x86_64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim
