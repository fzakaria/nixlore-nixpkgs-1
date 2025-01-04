From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tigerjython: 2.39 -> 2.40
Date: Sat, 04 Jan 2025 15:17:24 +0000
Message-ID: <370874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370874
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated version string from 2.39 to 2.40
- Captured new [compiled version](https://tjgroup.ch/download/TigerJython.tar.gz) from [Upstream](https://tigerjython.ch/de/products/download) to [web.archive.org](https://web.archive.org) and updated `fetchurl` parameters accordingly following the HowTo in the comments of package.nix.
- Created a new config file during build (following Q&A of [TigerJython](https://tobiaskohn.ch/jython/faq.html)) such that user specific GUI-Settings (workdir, recent files etc.) are now saved before closing the programm - hurray!
- Moved the additional Java Libraries to the Sub-Folder `Lib`- as required by the Readme.txt in the TigerJython.tar.gz

Quote: "Additional library modules can copied to the Lib subfolder of the installation
folder (where tigerjython2.jar resides). They are loaded automatically by
TigerJython."

- Built on platform(s)
  - [x] x86_64-linux

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370874
base-commit: 24cdd618a4aa260ec45752bf0e4ede3183f03d74
