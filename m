From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] solarus{,-quest-editor}: update, modernize and adopt; solarus-launcher: init at 2.0.0
Date: Thu, 05 Jun 2025 22:49:04 +0000
Message-ID: <411457.c2946704535@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457#issuecomment-2946704535
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411457`
Commit: `00447db15e4c869ca9cf63dc6d0ca97241e76b73`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- solarus
- solarus-launcher
- solarus-quest-editor
- solarus.dev
- solarus.lib

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- solarus
- solarus-launcher
- solarus-quest-editor
- solarus.dev
- solarus.lib
```
[nix-shell:~/.cache/nixpkgs-review/pr-411457]$ results/solarus-launcher-x86_64-linux/bin/solarus-launcher
results/solarus-launcher-x86_64-linux/bin/solarus-launcher: error while loading shared libraries: libQt6Svg.so.6: cannot open shared object file: No such file or directory

[nix-shell:~/.cache/nixpkgs-review/pr-411457]$ results/solarus-quest-editor-x86_64-linux/bin/solarus-editor
results/solarus-quest-editor-x86_64-linux/bin/solarus-editor: error while loading shared libraries: libQt6Svg.so.6: cannot open shared object file: No such file or directory
```
