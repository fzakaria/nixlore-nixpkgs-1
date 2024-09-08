From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tidal-hifi should be marked as unfree
Date: Sun, 08 Sep 2024 06:28:59 +0000
Message-ID: <340449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340449
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Package tidal-hifi repackages .deb file:
https://github.com/NixOS/nixpkgs/blob/574d1eac1c200690e27b8eb4e24887f8df7ac27c/pkgs/applications/audio/tidal-hifi/default.nix#L119

.deb file is built using `+wvcus` flavour of Electron that includes proprietary Widevine DRM:
https://github.com/Mastermindzh/tidal-hifi/blob/ef13933c66b9ef822b69d12c06db5ee4dcb5d4ba/build/electron-builder.base.yml#L4

However the package is currently considered to be MIT-licensed simply because the source code of tidal-hifi is MIT-licensed. Built application is however non-free.

### Notify maintainers

@qbit @spikespaz 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340449
