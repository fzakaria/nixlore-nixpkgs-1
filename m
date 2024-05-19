From: "alvaro121" <alvaro121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 125.0.3 does not change cursor when hovering hyperlinks
Date: Sun, 19 May 2024 20:28:17 +0000
Message-ID: <312986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312986
X-GitHub-Login: alvaro121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox 125.0.3 does not change the cursor when hovering over hyperlinks.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a webpage
2. Hover an hyperlink

### Expected behavior
The cursor should change to a hand or something.

### Screenshots
If applicable, add screenshots to help explain your problem.
![change](https://github.com/NixOS/nixpkgs/assets/25888077/6ed2c871-e5b2-4bcc-90cf-aab94566f75a)
![nochange](https://github.com/NixOS/nixpkgs/assets/25888077/8f650a29-bc0e-4ba4-ac57-3c7c782f501a)

### Additional context
The problem was reported in the [Firefox bug tracker](https://bugzilla.mozilla.org/show_bug.cgi?id=1893894) and a user [reported](https://bugzilla.mozilla.org/show_bug.cgi?id=1893894#c3) solving it installing KDE/Plasma 5, so maybe that should be added to the package.
I also tried installing the most recent Firefox version (126.0) from nixpkgs unstable and the problem reoccurred.

### Notify maintainers

@lovesegfault @mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.05 (Quokka), 22.05.20230101.0874168`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nix-unstable, nixos-23.11"`
 - channels(alvar): `"home-manager-23.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312986
