From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nerd-fonts: Corrupted font files
Date: Mon, 09 Dec 2024 18:30:15 +0000
Message-ID: <363677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363677
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Nerd Fonts files are corrupted after https://github.com/NixOS/nixpkgs/pull/354543. Trying to use them on any program shows an error.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Update the Nixpkgs flake to refer to a commit after the PR
2. Change the Nerd Fonts to use the new packages from #354543 (in my repo: https://github.com/Fryuni/config-files/commit/b0bd51cc686564996807a9148856209bd982ec44)
3. Try to open the new fonts on Font Viewer or use it on any application.

## Expected behavior

The font should work like before, being applied on applications and readable on Font Viewer.

## Screenshots

| New                                                                                                                                                                          | Old                                                                                                                                                                          |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| ![image](https://github.com/user-attachments/assets/d19c4baf-b399-4d43-a747-35ced32ff23a) | ![image](https://github.com/user-attachments/assets/0b1b8b5e-4e89-49cf-a1fc-a6fb449f66b9) |

## Additional context

Happens with all nerd fonts, not just `JetBrainsMono` from the print.

## Notify maintainers

@doronbehar @rc-zb

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363677
