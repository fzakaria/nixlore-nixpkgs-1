From: "fmassot" <fmassot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quickwit: Include and reference default config file
Date: Thu, 15 Feb 2024 09:39:33 +0000
Message-ID: <289000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289000
X-GitHub-Login: fmassot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Quickwit 0.6.4 is already present ([last PR](https://github.com/NixOS/nixpkgs/pull/259085)), 0.7.1 was recently released.

Changes from 0.6.4 to 0.7.1: https://github.com/quickwit-oss/quickwit/compare/v0.6.4...v0.7.1

Also, we recently received [feedback](https://github.com/quickwit-oss/quickwit/discussions/4534) from a nix user who installed Quickwit:

```
nix-shell -p quickwit

quickwit run
✘ Command failed: Failed to load node config.

Caused by:
    0: StorageError(kind=NotFound, source=No such file or directory (os error 2))
    1: No such file or directory (os error 2)
    2: Failed to read file file:///home/niklas/tmp/quickwit/config/quickwit.yaml

```

It could be nice to get this config file installed so the user can just run `quickwit run` without this error. However, I'm not a nix user so I don't know if this is good practice or not.

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289000
