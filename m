From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: Error: No module named 'fontTools'
Date: Wed, 18 Dec 2024 13:10:20 +0000
Message-ID: <366147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366147
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When running `ebook-polish --subset-fonts` on an EPUB book with embedded fonts, the error ` Error: No module named 'fontTools'` is reported.
```
------------------------------ REPORT ------------------------------
## Polishing: EPUB

### Subsetting embedded fonts
Subsetting font: CCTheStoryBegins-Regular
Unsupported font: OEBPS/Fonts/CCTheStoryBegins-Embed.ttf, ignoring. Error: No module named 'fontTools'
No embedded fonts found
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `ebook-polish --subset-fonts book.epub` on an EPUB with embedded fonts.

## Expected behavior

It should subset the fonts, i.e. removing unused symbols, and reduce the size of the EPUB file.

## Screenshots

## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4-200.fc41.x86_64, Fedora Linux, 41.20241217.0 (Sway Atomic), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jordan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lknx1arna0x37dg61ixsjbdlwcy9dvld-lix-2.91.1/share`
 - nixpkgs: `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source`
```
## Notify maintainers

@pSub

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366147
