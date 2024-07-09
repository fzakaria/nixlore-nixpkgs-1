From: "eminentv" <eminentv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remmina Weird Special Key Behavior
Date: Tue, 09 Jul 2024 19:55:20 +0000
Message-ID: <325928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325928
X-GitHub-Login: eminentv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Having a weird keyboard behaviour inside Remmina rdp connection. Letters works fine as expected, but any special key (ctrl, alt, enter, tab...) comes out as as letter instead. (Backspace as an "u" for exemple).

I tried changing preferences > rdp > keyboard options but the problem persists.

It has been reported that if they uninstall the Flatpak version and install RPM version it works. However, I am new to NixOS so I am still figuring that piece out to change the package to install.

Having the same issue, but copied the response from another user on Reddit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Remmina 1.4.35 from NixPackages

### Expected behavior
Expected all special keys to act correctly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7-zen1, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/2nnisw4pxbifisbkg58hrnis9ycs5ah1-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325928
