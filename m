From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-updates] 2024/03/07 - major updates
Date: Fri, 08 Mar 2024 16:45:40 +0000
Message-ID: <294305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bulk update of python packages, that includes major version bumps.

### Known Issues:
- [x] fonttools fails some tests; cc @sternenseemann 
- [x] trio has a broken test environment
- These packages are getting stuck on hydra
  - [x] [asks](https://hydra.lossy.network/log/p6khini84wd0sidl8qmp91skf48pyi5r-python3.12-asks-3.0.0.drv) 
  - [x] caldav
  - [x] connexion
  - [x] [pyinsteon](https://hydra.lossy.network/log/ig2gk6j3sizmrb0l6hnlvlisw81z5xby-python3.12-pyinsteon-1.5.3.drv)
  - [ ] [clustershell](https://hydra.lossy.network/log/r6d056j02dv1kv3fy569bq1pjh56g000-python3.11-ClusterShell-1.9.2.drv)

### Latest eval report

- https://hydra.lossy.network/jobset/nixpkgs/python-updates
- https://shells.darmstadt.ccc.de/~hexa/137.html

---

Closes #287619
Closes #292435 
Closes #292778
Closes #285504
Closes #282252
Closes #282458
Closes #283022
Closes #287356
Closes #292088
Closes #292849
Closes #285273

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294305
base-commit: a2569dbec0e771c361f23d413b1ace61c3a7cc67
