From: "heraplem" <heraplem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LANraragi: "Read-only file system" when generating thumbnails
Date: Tue, 27 Aug 2024 09:22:01 +0000
Message-ID: <337669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337669
X-GitHub-Login: heraplem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Any attempt to download or generate thumbails with LANraragi (using `services.lanraragi.enable`) fails with the message "Read-only file system".

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable lanraragi
2. Watch for error messages with `journalctl -fu lanraragi`
3. Try to download an archive; alternatively, manually import an archive and try to generate thumbnails.

### Expected behavior
The archive should be successfully imported, or thumbnails should be generated.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240725.2122a9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337669
