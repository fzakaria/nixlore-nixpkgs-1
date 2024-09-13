From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs root snapshot not found after updating to zfs 2.2.6
Date: Fri, 13 Sep 2024 09:38:51 +0000
Message-ID: <341542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341542
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
my blank snapshot that I roll back to at every boot is not found after switching to zfs 2.2.6 - I have confirmed it is neither the kernel nor the disko / impermanence version causing this.

we boot successfully but we get some issues later for e.g. mounting changes permanent datasets

i have tried with kernels 6.10 and 6.6

### Expected behavior
zfs successfully rolls back to blank snapshot

### Additional context

something else I don't know if it's supposed to happen is that it fails to find the blank snapshot *before* prompting for decryption - afaiu this should be part of the same pool

my disk config can be found here:

https://git.mangoiv.com/mangoiv/dotfiles/src/branch/main/modules/nixos/p14/disko.nix

### Notify maintainers

@amarshall

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341542
