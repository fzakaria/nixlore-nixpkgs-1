From: "gaerfield" <gaerfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix hash mismatch for rambox 2.4.0
Date: Mon, 14 Oct 2024 07:30:08 +0000
Message-ID: <348469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348469
X-GitHub-Login: gaerfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the hash with the one mentioned for rambox 2.4.0. I didn't checked, what has changed on rambox though (and why there's a hash mismatch for this version).

```
home-manager switch --flake .
warning: Git tree '/home/blaschke/nixos-config' is dirty
warning: Git tree '/home/blaschke/nixos-config' is dirty
warning: Git tree '/home/blaschke/nixos-config' is dirty
warning: Git tree '/home/blaschke/nixos-config' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/8a2rrqh5sqwkgih9i68rfhkihwfaal3b-Rambox-2.4.0-linux-x64.AppImage.drv':
         specified: sha256-pm4Ji1gv5vNMgB9ZWNKMLZSUE9wBklQ/MnFOKHP+Rcc=
            got:    sha256-x9GDiSkkO0zYx/veB6xSr6/9/SW6JRTGAASlvWd/P0c=
error: 1 dependencies of derivation '/nix/store/ixxv83v52d7y49rcwy17a7vm8nm6rvf3-rambox-2.4.0-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m56xypr32lri9hgr77ismcm8jyj1q7jy-rambox-2.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/10ivjyygh78pnyx8xski1h2dsigff8f0-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fhd7rv7mgnwjdgbgs92fgk1nxj7j5rjx-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c4h05ipafpgm0xj048fy55fhh69hwp6l-rambox-2.4.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8nqyya3w5l3dlkpbpxpxhhlb32c4lp2k-home-manager-generation.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348469
base-commit: 02289590e9ff14e8e3aebeedd54eddccebef61bc
