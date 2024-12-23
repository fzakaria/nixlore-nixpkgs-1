From: "jheidbrink" <jheidbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPU6 drivers fail to build in NixOS 24.11 (already fixed on unstable)
Date: Mon, 23 Dec 2024 17:00:40 +0000
Message-ID: <367697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367697
X-GitHub-Login: jheidbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

build a config containing
```
hardware.ipu6.enable = true;
hardware.ipu6.platform = "ipu6ep";
```

on the 24.11 branch.


## Additional context

There is a fix in #357050 but it's not backported to 24.11.
See discourse thread https://discourse.nixos.org/t/upgrade-to-nixos-24-11-fails-due-to-ipu6-driver/57622/3

## Notify maintainers

CC @flokli  as you authored #357050 and @matejc as you reviewed the PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367697
