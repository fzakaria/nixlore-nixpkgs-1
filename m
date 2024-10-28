From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra: gray bar on display larger than ~1200px
Date: Mon, 28 Oct 2024 15:42:38 +0000
Message-ID: <351922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351922
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On xpra, when connecting then resizing the window to above ~1200px, there is a gray bar that appears, and cursor inputs on the gray bar do not count. xrandr shows the right size. When windows are fullscreened, they go into the gray bar, but clicking on the gray bar where buttons should be does not work. It doesn't matter if I use the html5 viewer or the native viewer, it doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install xpra, xpra as the display manager is not necessary
2. start-desktop and --start=startplasma-x11
3. Connect/attach

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I am trying to use plasma 6.

### Notify maintainers

@offlinehacker @numinit @mvnetbiz

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351922
