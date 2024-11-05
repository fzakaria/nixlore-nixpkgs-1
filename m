From: "SeungheonOh" <SeungheonOh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: expressvpnd-fhsenv-rootfs
Date: Tue, 05 Nov 2024 14:45:38 +0000
Message-ID: <353844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353844
X-GitHub-Login: SeungheonOh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build expressvpnd-fhsenv-rootfs

### Build log
```
conf $ nix log /nix/store/1gyqacwz41bhydifsnrgi993wn1881fz-expressvpnd-fhsenv-rootfs.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/1gyqacwz41bhydifsnrgi993wn1881fz-expressvpnd-fhsenv-rootfs.drv^*'
structuredAttrs is enabled
chmod: cannot access 'sbin': No such file or directory
```
### Additional context
### Notify maintainers

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353844
