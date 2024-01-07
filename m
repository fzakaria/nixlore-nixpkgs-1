From: "Keithagy" <Keithagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS graphical installer fails with a segfault
Date: Sun, 07 Jan 2024 05:55:24 +0000
Message-ID: <279299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279299
X-GitHub-Login: Keithagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running the graphical installer from an installation USB works fine, but the installation process fails with logs indicating a segmentation fault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create boot medium per [manual page](https://nixos.org/manual/nixos/stable/#sec-booting-from-usb)
2. Run `Install System` upon booting into desktop environment
3. Follow installation wizard prompts, selecting option to completely erase an existing disk and install (swap option selected with Hibernate)

### Expected behavior
Installer should succeed with the ability to reboot into nixOS installed on my PC hardware

### Screenshots
N/A

### Additional context
Full installer logs available here: https://termbin.com/1yhn
Ctrl-F `segmentation` to see errors (at least, what appears to be the errors as far as I can tell)

### Notify maintainers

### Metadata
N/A -- nixOS was not installed

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279299
