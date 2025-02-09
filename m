From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jefferson: relax cstruct dependency
Date: Sun, 09 Feb 2025 22:08:01 +0000
Message-ID: <380735.c2646622185@nixpkgs.nixlore.dev>
In-Reply-To: <380735@nixpkgs.nixlore.dev>
References: <380735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380735#issuecomment-2646622185
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 380735`

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/13229941204

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- garble

  :white_check_mark: 6 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- jefferson
- jefferson.dist
- unblob
- unblob.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- jefferson
- jefferson.dist
- unblob
- unblob.dist

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- jefferson
- jefferson.dist
- unblob
- unblob.dist

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- binwalk
- ghidra-extensions.ghidraninja-ghidra-scripts
- jefferson
- jefferson.dist
- unblob
- unblob.dist

---

Not sure why and how to fix, I'm going to continue working on this tomorrow evening.
