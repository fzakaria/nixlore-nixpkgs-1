From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sudo systemctl soft-reboot` doesnt work
Date: Fri, 13 Sep 2024 11:32:56 +0000
Message-ID: <341564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341564
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`sudo systemctl soft-reboot` doesnt work, it gives
``` Call to Reboot failed: Access denied ```
### Steps To Reproduce
Steps to reproduce the behavior:
1. run `sudo systemctl soft-reboot`

### Expected behavior
it should perform a soft reboot

### Additional context
#268521

### Notify maintainers
@NixOS/systemd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - channels(alper): `""`
 - nixpkgs: `/nix/store/qpg5mwsind2hy35b9vpk6mx4jimnypw0-source`


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341564
