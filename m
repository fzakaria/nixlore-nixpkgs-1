From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark-qt fails to build from source
Date: Mon, 18 Mar 2024 03:01:14 +0000
Message-ID: <296804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296804
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't build wireshark-qt due to source archive hash mismatch.
```
error: hash mismatch in fixed-output derivation '/nix/store/f7h76ivw219pz659wxa7ncdmqs3kmg3n-source.drv':
         specified: sha256-ooCJYmSOMOVnA82k3lOMWP4FL7ZHYUBqtl8MprD7rwo=
            got:    sha256-NmxDDsOC3JOsOuOT68H42v0LKBrTJ0XLXDbMVCT3BnQ=
error: 1 dependencies of derivation '/nix/store/2yvdcqxq56m8bbvwn7mwjnsvkg5284sl-wireshark-qt-4.0.12.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Disable the cache.nixos.org substituter
2. nix-shell -p wireshark-qt

### Additional context
nixpkgs 23.11.5408.8ac30a39abc5

### Notify maintainers
@bjornfor @fpletz @paveloom

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296804
