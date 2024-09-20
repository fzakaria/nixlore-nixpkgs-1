From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sunshine: Missing amd and intel gpu encoding deps
Date: Fri, 20 Sep 2024 03:42:03 +0000
Message-ID: <343169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343169
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
sunshine is built with an override for cuda but not for amd or intel

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to encode on amd, fails

### Expected behavior
For at least rocm/amd support to be added

### Additional context
[arch example of needed deps](https://github.com/LizardByte/Sunshine/blob/f68de7da934285ebaa4cde24ad1db7ad77a2c300/packaging/linux/Arch/PKGBUILD#L47)

### Notify maintainers
@devusb

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343169
