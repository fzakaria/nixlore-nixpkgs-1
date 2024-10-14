From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsForQt5.libqglviewer on aarch64-darwin
Date: Mon, 14 Oct 2024 08:41:46 +0000
Message-ID: <348484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348484
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On hydra since 2023-04-24: https://hydra.nixos.org/build/275053664

### Steps To Reproduce

Steps to reproduce the behavior:
1. build libsForQt5.libqglviewer

### Build log

https://paste.inpt.fr/?a446af3c043ae6a4#D8SpJp4gg3fx2FVtcsBvEjNqBYAkbwmF6c3R9Q4Q1nEr

Important part is:
```
/nix/store/jgj8agm85njaw48kq8m0qx6xhkialg76-qtbase-5.15.14-dev/bin/qmake -install qinstall QGLViewer.framework /Library/Frameworks/QGLViewer.framework
Could not create link: No such file or directory
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348484
