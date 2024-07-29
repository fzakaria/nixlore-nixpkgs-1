From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build kdePackages.kdepim-runtime with libetebase
Date: Mon, 29 Jul 2024 16:35:00 +0000
Message-ID: <330893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330893
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

EteSync is a "secure, end-to-end encrypted, and privacy respecting sync for your contacts, calendars, tasks and notes."

Since GSoC 2020 KDE supports it. `kdepim-runtime` automatically detects `libetebase` if it is installed and builds the appropriate modules.

Since last month `libetesync` is packaged for NixOS, cf. https://github.com/NixOS/nixpkgs/issues/244286.  What is missing is adjusting the build of `kdePackages.kdepim-runtime` to use it.

### Expected behavior

KDE PIM has a "EteSync Groupware Resource".  Following https://www.etesync.com/user-guide/kontact/ sets up sync with etesync.

### Additional context

* User guide: https://www.etesync.com/user-guide/kontact/ ("build from source" link points to a site that is gone)
* Build instructions: https://web.archive.org/web/20210226064244/https://thejollyblog.tech/posts/kde/etesync-v2-kontact/

### Notify maintainers

@ttuegel, @SuperSandro2000, @NickCao, @mjm, @LunNova, @K900, @ilya-fedin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330893
