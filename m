From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: pycrdt 0.8.24 (yanked) -> 0.8.31 or 0.9.0
Date: Sun, 07 Jul 2024 18:12:01 +0000
Message-ID: <325323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325323
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pycrdt 0.8.24 (our current version on stable and unstable) has been yanked from pypi: https://pypi.org/project/pycrdt/#history

This is due to it being quite broken: https://github.com/jupyterlab/jupyter-collaboration/issues/308

So it and its dependent packages (pycrdt-websocket) need a bump and probably a backport on stable as well.

However, the latest release of jupyter-collaboration might not support 0.9.0 yet, but 0.8.31 is probably fine.

---

- Package name: python3Packages.pycrdt
- Latest released version: 0.8.31 and 0.9.0
- Current version on the unstable channel: 0.8.24 __yanked on pypi__
- Current version on the stable/release channel: 0.8.24 __yanked on pypi__
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

---

**Notify maintainers**
Jupyter team: @GaetanLepage, @natsukium, @thomasjm 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325323
