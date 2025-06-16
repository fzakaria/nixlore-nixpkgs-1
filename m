From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kapitano: init at 1.1.2
Date: Mon, 16 Jun 2025 04:57:26 +0000
Message-ID: <417133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### PR 描述：

**Add `[kapitano](https://codeberg.org/zynequ/Kapitano)`: a modern GTK4/libadwaita frontend for ClamAV**

This PR adds a new package: [`kapitano`](https://codeberg.org/zynequ/Kapitano), a modern and simple ClamAV GUI frontend using GTK4 and libadwaita. It's a lightweight application for scanning files and directories using ClamAV, designed with a GNOME/Adwaita UI.

Fixes #416861

---

### Things done

* Built on platform(s)

  * [x] x86\_64-linux
* [x] Tested basic functionality of the application (`./result/bin/kapitano` launches GUI and works with ClamAV)
* [x] Confirmed runtime Python deps (`gi`, `cairo`) available via `propagatedBuildInputs`
* [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---

This is a small, standalone GTK4 application and a good candidate for inclusion in `nixpkgs`. Maintainer has been added to `meta.maintainers`.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417133
base-commit: 13a6c1a2d08ea41223d24a3f2867802a7e4f556d
