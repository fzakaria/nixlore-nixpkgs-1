From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system fails to rebuild with `services.guix.enable = true;`
Date: Tue, 19 Dec 2023 15:33:12 +0000
Message-ID: <275432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275432
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `services.guix.enable = true;`
2. rebuild system
3. error `ln: failed to create symbolic link '/home/kiara/.config/guix/current': No such file or directory`

### Expected behavior
builds ok

### Additional context
error seems to refer to https://github.com/NixOS/nixpkgs/pull/264331/files#diff-b0e48b200c36694c9d20e62d541c57bb3297052e2a0243cd6f1a2c7efae92507R28

### Notify maintainers
@foo-dogsquared 

### Metadata
running system flake on `nixos-unstable-small`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275432
