From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 KMail fails to find akonadi_control
Date: Thu, 29 Feb 2024 22:55:02 +0000
Message-ID: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Turns out my KMail was actually the Plasma 5 one. Updating to kdePackages to fix some other applications being weird brought in the newer KMail but it is unusable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#kdePackages.kmail`
2.
```
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
```
3. Can't interact with the KMail window because it is covered by an overlay saying akonadi is not running.

### Notify maintainers
 
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240228.9099616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source`
```

(it's just plain nixos-unstable via flakes)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292450
