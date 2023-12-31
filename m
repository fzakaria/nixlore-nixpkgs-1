From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-theme-extra: depends on both gtk2 and gtk3
Date: Sun, 31 Dec 2023 16:21:52 +0000
Message-ID: <277944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277944
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gnome-theme-extra` currently has a (build- and runtime) dependency on both gtk2 and gtk3.

With GTK 2 being EOL (https://blog.gtk.org/2020/12/16/gtk-4-0/), you'd expect the gtk2 dependency to become increasingly rarely needed.

Would it be possible to avoid the gtk2 dependency for the common case, only enabling it in for the remaining cases where it is necessary? Perhaps by splitting the package or creating an option?

/cc @NixOS/gnome 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277944
