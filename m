From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_system_st?= =?utf-8?q?ate=E2=80=9D?=
Date: Sun, 10 Dec 2023 16:48:52 +0000
Message-ID: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Added a chapter documenting the necessary persistent state, as per @RaitoBezarius' suggestion in #268995.

## Things done

- Manual build on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Get all manpage links to resolve
  - [x] systemd: added all manpages w/ a generating script
  - [ ] `pkgs.shadow` manpages
    Upstream does not have a canonical url for manpages (rendered to HTML)
  - [x] Added a script checking all URLs in `doc/manpage-urls.json` are valid
    Removed one broken link that was not used (based on text search through all `.md` files)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273384
base-commit: 1a5412e14030d2a00281021d5f8ef05b31027912
