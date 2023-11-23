From: "m5x" <m5x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm core dumps with budgie-desktop because of missing xwayland-allow-byte-swapped-clients in mutter gsettings schema
Date: Thu, 23 Nov 2023 14:49:02 +0000
Message-ID: <269446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269446
X-GitHub-Login: m5x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Budgie desktop stopped working a few months ago on `nixpkgs-unstable` because `mutter` gsettings schema supplied by Budgie is missing settings `xwayland-allow-byte-swapped-clients` which was recently added to `mutter`. This causes `gdm` to crash during startup making Budgie DE setup unusable.

### Steps To Reproduce
1. Build budgie-desktop from `nixpkgs-unstable`.
2. Reboot.

### Notify maintainers
@FedericoSchonborn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269446
