From: "Anonymous4045" <Anonymous4045@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: sonarr-bin
Date: Sun, 12 Jan 2025 17:37:39 +0000
Message-ID: <373246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373246
X-GitHub-Login: Anonymous4045
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description
Sonarr is already in nixpkgs, however in commit https://github.com/NixOS/nixpkgs/commit/b7c782f8a41410867e5d34aafb3d8a6d6d6b81d4 it was changed to a source build rather than downloading upstream binaries. I believe having the option to use the precompiled builds is still very helpful for some users with potentially underpowered servers.
I'm requesting that we have the source build be the default, but users may explicitly set the package to the binary version.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373246
