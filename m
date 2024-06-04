From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsForQt5.pix
Date: Tue, 04 Jun 2024 03:58:32 +0000
Message-ID: <317089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317089
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```console
nix build -L .#libsForQt5.pix
```
### Build log

- https://gist.github.com/ConnorBaker/d6228e2897693946f98793b92fabe61a
- https://hydra.nixos.org/build/261901825

Note that the build failure is not limited to `aarch64-linux`.

### Additional context

I don't know why the header is missing. Looking at the documentation, it should be available: https://api.kde.org/mauikit/mauikit-imagetools/html/geolocation_2kdtree_8hpp_source.html.

### Notify maintainers

@onny

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[connorbaker@nixos-desktop:~/nixpkgs]$ nix-info --markdown --sandbox --host-os
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317089
