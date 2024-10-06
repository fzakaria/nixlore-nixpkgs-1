From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-bridge-gui won't accept --minimize argument in xdg.autostart entry
Date: Sun, 06 Oct 2024 04:47:11 +0000
Message-ID: <346799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346799
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When adding `protonmail-bridge-gui` to home-manager for the purpose of `xdg.autostart`, I cannot add the argument `--minimize` in order to ensure that `protonmail-bridge-gui` minimizes on first boot of NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an `xdg.autostart` entry for `protonmail-bridge-gui` and add `--minimize` at the end of the exec string.
2. Reboot

### Expected behavior
I would expect `protonmail-bridge-gui` to minimize on boot when adding the `--minimize` argument, like other applications do.

### Notify maintainers
@daniel-fahey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346799
