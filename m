From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mullvad-vpn "APP IS OUT OF SYNC" after 24.05 upgrade
Date: Sun, 23 Jun 2024 14:20:48 +0000
Message-ID: <321971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321971
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to 24.05 I get a "APP IS OUT OF SYNC Please quit and restart app" error on the Mullvad GUI

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update from 23.11 to 24.05 while having `mullvad-vpn` installed and configured.

### Expected behavior
The Mullvad GUI says "App out of sync Please quit and restart app" but seems to work normally otherwise.

### Screenshots
![Screenshot from 2024-06-22 13-20-54](https://github.com/NixOS/nixpkgs/assets/105451387/1c72aa14-ecde-4d47-bab4-f099ce9a62e8)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Br1ght0ne @ymarkus @ataraxiasjel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240619.dd457de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(david): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/2lvj8bm21ymxra61dqrc4xpzr8njgywj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321971
