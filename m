From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6.1 system settings pages fail to load without kdePackages.kirigami
Date: Wed, 03 Jul 2024 15:22:22 +0000
Message-ID: <324364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324364
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
window management section of system settings app doesn't work without installing the kirigami package.
It showed a series of `Failed to load QML file` errors pointing to /kirigami/... directories.
Installing `kdePackages.kirigami` solved the issue.
Shouldn't this be included in the Plasma default packages?

### Screenshots
working state:
![image](https://github.com/NixOS/nixpkgs/assets/50653293/c114bd1b-7a9f-4f28-8b72-3d47ed2ee7ad)
error:
![image](https://github.com/NixOS/nixpkgs/assets/50653293/025954de-9356-4550-94f9-601ceb33ffc6)

### Notify maintainers

@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11.20240624.2893f56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.0`
 - nixpkgs: `/nix/store/bi5zxc0v5g6ylygdwyqzh280sccg3ykb-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324364
