From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect license: xz
Date: Mon, 13 Jan 2025 00:49:27 +0000
Message-ID: <373326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373326
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `xz` package states that the [license is either GPLv2 or LGPLv2](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/compression/xz/default.nix#L92) - this is true for some parts pf the package but not for developers using the library: https://tukaani.org/xz/#_licensing & https://github.com/tukaani-project/xz/blob/master/COPYING. The library itself is under a 0BSD license though some tools shipped with the release come under different licenses: https://github.com/tukaani-project/xz/blob/master/COPYING. This looks somewhat complicated to resolve accurately, but it feels that at least the `.dev` output likely should not have the same `.meta.license` field as `.out` which _may_(?) contain binaries which need another license.


## Notify maintainers

@svanderburg 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373326
