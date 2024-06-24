From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.installed-tests.pipewire (pipewire)
Date: Mon, 24 Jun 2024 10:47:51 +0000
Message-ID: <322148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322148
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

At master:
1. nix build .#nixosTests.installed-tests.pipewire

### Build log

```
>   File "/nix/store/sffpwqark4h2969lwniqicnfpzvqsmc7-nixos-test-driver-1.1/lib/python3.11/site-packages/test_driver/machine.py", line 611, in succeed
       >     raise Exception(f"command `{command}` failed (exit code {status})")
       > Exception: command `gnome-desktop-testing-runner  -d '/nix/store/wkw7lszrap1x9hbca4snflcn6vr6lc15-pipewire-1.0.7-installedTests/share'` failed (exit code 2)
```
Logs: https://termbin.com/kvnc

### Additional context

- Test is failing for master.

(Opening issue to track issue until resolution.)

### Notify maintainers

CC @kranzes @k900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322148
